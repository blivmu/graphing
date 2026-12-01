#ifndef DIGRAPH_T
#define DIGRAPH_T


#include<iostream>
using std::cin;
using std::cout;
using std::cerr;
using std::endl;
using std::ws;
using std::ios;
using std::ostream;


#include<fstream>
using std::ifstream;

#include<string>
using std::string;

#include<cctype>



#include<list>
#include<vector>
#include<queue>
#include<stack>
#include<conio.h>							//for getche()

#include<limits>	// for prim's algorithm, used to get max value of typename "W"







/////////////////////////////////// Digraph ///////////////////////////////////
//
// function name      : Digraph
//
// purpose            : constructor
//
// input parameters   : none
//
// output parameters  : none
//
// return value       : none
//
///////////////////////////////////////////////////////////////////////////////



template< typename V, typename W >
Digraph<V, W>::Digraph()
{
	num_of_verticies = 0;		// Initialize num_of_verticies to 0
}



/////////////////////////////////// ~Digraph //////////////////////////////////
//
// function name      : ~Digraph
//
// purpose            : destructor
//
// input parameters   : none
//
// output parameters  : none
//
// return value       : none
//
///////////////////////////////////////////////////////////////////////////////



template< typename V, typename W >
Digraph<V, W>:: ~Digraph()
{
	// Clear the "graph_array" vector 
	graph_array.clear();
	// Reset num_of_verticies to 0
	num_of_verticies = 0;
}



/////////////////////////////////// set_size //////////////////////////////////
//
// function name      : set_size
//
// purpose            : determines the  number of lines in the input file; 
//						ie the number of verticies in the graph
//
// input parameters   : none
//
// output parameters  : one called inFile
//
// return value       : none
//
///////////////////////////////////////////////////////////////////////////////



template< typename V, typename W >
void Digraph<V, W>::set_size(ifstream& inFile)
{
	
	// check to see if file is successfully found and open
	if (!inFile.is_open()) {
		cout << "\nError! Cannot open file. Please try the program again.\n";
		return;
	}
	else
	{
		cout << "Successfully opened file.\n\n";
	}

	// reset "num_of_vertices"
	num_of_verticies = 0;

	// checking for each line in the text file (if successfully open)
	string line;
	while (std::getline(inFile, line)) 
	{
		// if line isn't empty (a valid vertex line contains '#'):
		if (line.find('#') != string::npos)
		{
			num_of_verticies++;		// increase "num_of_verticies" by 1 per line
		}
	}

	// reset file stream for getDigraph() later by moving its pointer back
		// to the very start (top left) of the file
	inFile.clear();
	inFile.seekg(0, ios::beg);
}



/////////////////////////////////// get_size //////////////////////////////////
//
// function name      : get_size
//
// purpose            : gets the size of the "array" which holds the verticies 
//						of the graph
//
// input parameters   : none
//
// output parameters  : none
//
// return value       : num_of_verticies of type int
//
///////////////////////////////////////////////////////////////////////////////



template< typename V, typename W >
int  Digraph<V, W>::get_size()
{
	return num_of_verticies;
}


/////////////////////////////////// getDigraph ////////////////////////////////
//
// function name      : getDigraph
//
// purpose            : retrives the input file info and stores it as a vector. 
//						The graph is stored implicitly in file
//
// input parameters   : none
//
// output parameters  : one called inFile
//
// return value       : none
//
///////////////////////////////////////////////////////////////////////////////



template< typename V, typename W >
void Digraph<V, W>::getDigraph(ifstream& inFile)
{

	vertex<V, W>  v;
	edge_representation<V, W> e;
	std::list< edge_representation<V, W> > edgeList;
	std::vector<vertex<V, W> > graph;

	// for the # of verticies (# of lines in .txt file), loop:
	for (int i = 0; i < num_of_verticies; i++) 
	{
		// initialize current line by clearing previous "edgeList" vector and taking 
			// the first word (string, _ for spaces) and storing it as "name" of "v"
		edgeList.clear();

		// skips to the next valid string of text (which will be the next vertex name)
			// and sets the "name" of "v" to it (skips all empty space/lines before it)
		if (!(inFile >> v.name))
		{
			break;
		}
		inFile >> ws;

		// while the next entry in "inFile" is not '#' (line is not ended yet), AND
			// the END of the .txt file has not yet been reached ( .good() ), loop:
		while (inFile.good() && (inFile.peek() != '#')) 
		{
			// take in the edge's name and weight, and push it into the "edgeList" list
				// also skip the subsequent empty space (ws)
			inFile >> e.name >> e.weight;
			edgeList.push_back(e);
			inFile >> ws;
		}

		// once the while loop above ends, the last thing not traversed over in the
			// current line is the hashtag (#), so get rid of it
		char junkChar;
		inFile >> junkChar;

		// set the "edgeList" of "v" to the final "edgeList" found from this line, and
			// push it into the "graph" vector
		v.edgeList = edgeList;
		graph.push_back(v);

	}

	// set the Digraph's "graph_array" vector to the final "graph" vector found above
	graph_array = graph;

	// close the file for organization purposes (no longer needed from here)
	inFile.close();
}




/////////////////////////////////// isVertex //////////////////////////////////
//
// function name      : isVertex
//
// purpose            : determines whether input is a vertex in the graph. 
//						Returns the index/location if in;otherwise returns -666
//
// input parameters   : none
//
// output parameters  : one of type V, called v
//
// return value       : an int
//
///////////////////////////////////////////////////////////////////////////////



template< typename V, typename W >
int Digraph<V, W>::isVertex(V& v)
{

	// looping through each index in the vertex array (graph_array), check to see
		// if index [i] of the array is the desired vertex being searched for,
		// and if so then return that index number.
	for (int i = 0; i < num_of_verticies; i++)
	{
		if (graph_array[i].name == v)
		{
			return i;
		}
	}

	// else, if entire vertex array has been searched already and "v" was not found:
	return -666;
}





/////////////////////////////////// isUniEdge /////////////////////////////////
//
// function name      : isUniEdge 
//
// purpose            : determines if the edge from v1 to v2 is an edge in the 
//						graph. Returns the location or index of the first vertex 
//						v1 if the edge is present in the graph; 
//						otherwise returns -666
//
// input parameters   : none
//
// output parameters  : two of type V, called v1 and v2
//
// return value       : an int - the index/location of the start vertex if 
//						it's present in the graph; otherwise -666
//
///////////////////////////////////////////////////////////////////////////////



template< typename V, typename W >
int Digraph<V, W>::isUniEdge(V& v1, V& v2)
{

	// first check to see if both vectors are actually in the graph or not
	if (isVertex(v1) == -666 || isVertex(v2) == -666) {
		return -666;
	}
	
	// initialize a variable to hold the index location of vertex 1 (v1)
	int indexOfv1 = isVertex(v1);

	// create a temporary queue to hold all the names (V) of adjacent vertices to v1
	std::queue<V> vertexNameQueue;

	// for every edge adjacent to v1 (graph_array[indexOfv1]), push its name to the queue
	for (edge_representation<V, W> adjacentEdge : graph_array[indexOfv1].edgeList) 
	{
		vertexNameQueue.push(adjacentEdge.name);
	}

	// loop through the queue checking to see if one of the adjacent vertex names matches v2
	while (!vertexNameQueue.empty()) 
	{
		if (vertexNameQueue.front() == v2) 
		{
			return indexOfv1;
		}
		else
		{
			vertexNameQueue.pop();
		}
	}

	// if loop above doesn't return, then "v2" is not an adjacent vertex of v1, thus return -666:
	return -666;
}





/////////////////////////////////// isBiDirEdge ///////////////////////////////
//
// function name      : isBiDirEdge
//
// purpose            : determines if there is an edge from v1 to v2 and 
//						from v2 to v1 in the graph. Returns the location
//                      or index of the first vertex v1 if the edge is present 
//						in the graph; otherwise returns -666
//
// input parameters   : none
//
// output parameters  : two of type V, called v1 and v2
//
// return value       : an int - the index/location of the start vertex if it's 
//						present in the graph; otherwise -666
//
///////////////////////////////////////////////////////////////////////////////




template< typename V, typename W >
int Digraph<V, W>::isBiDirEdge(V& v1, V& v2)
{
	// below is a copy of the "isUniEdge" function definition, modified to also check
		// if v2 directs back to v1 as well

	// first check to see if both vectors are actually in the graph or not
	if (isVertex(v1) == -666 || isVertex(v2) == -666) {
		return -666;
	}

	// initialize a variable to hold the index location of vertex 1 (v1)
	int indexOfv1 = isVertex(v1);

	// create a temporary queue to hold all the names (V) of adjacent vertices to v1
		// and later for v2
	std::queue<V> vertexNameQueue;

	// for every edge adjacent to v1 (graph_array[indexOfv1]), push its name to the queue
	for (edge_representation<V, W> adjacentEdge : graph_array[indexOfv1].edgeList)
	{
		vertexNameQueue.push(adjacentEdge.name);
	}

	// NEW: initialize a bool var. for if there is an edge from v1 to v2
	bool v1_to_v2 = false;

	// loop through the queue checking to see if one of the adjacent vertex names matches v2
	while (!vertexNameQueue.empty())
	{

		// NEW: if v2 is adjacent from v1, then "v1_to_v2" = true and break out of loop early
		if (vertexNameQueue.front() == v2)
		{
			v1_to_v2 = true;
			break;
		}

		else
		{
			vertexNameQueue.pop();
		}
	}

	// NEW: if v2 is an adjacent vertex from v1, then check if v2 directs back to v1 also
	if (v1_to_v2) 
	{

		// start by clearing whatever left's in the queue
		while (!vertexNameQueue.empty())
		{
			vertexNameQueue.pop();
		}

		// initialize a variable to hold the index location of vertex 2 (v2)
		int indexOfv2 = isVertex(v2);

		// for every edge adjacent to v2, push its name into the queue
		for (edge_representation<V, W> adjacentEdge : graph_array[indexOfv2].edgeList)
		{
			vertexNameQueue.push(adjacentEdge.name);
		}

		// loop through the queue checking to see if one of the adjacent vertex names matches v2
		while (!vertexNameQueue.empty())
		{
			// if v1 is adjacent back from v2, then return index of v1
			if (vertexNameQueue.front() == v1)
			{
				return indexOfv1;
			}
			else
			{
				vertexNameQueue.pop();
			}
		}
		
	}


	// if loop above doesn't return, then "v2" is either not an adjacent vertex of v1, or 
		// v2 is an adjacent vertex of v1 but v2 isn't directed back at v1, thus return -666:
	return -666;
}





/////////////////////////////////// addVertex /////////////////////////////////
//
// function name      : addVertex
//
// purpose            : adds a vertex to the graph if it's not there
//
// input parameters   : none
//
// output parameters  : one of type V, called v
//
// return value       : an int; the location/index of the vertex if added; 
//						otherwise -666
//
///////////////////////////////////////////////////////////////////////////////



template< typename V, typename W >
int Digraph<V, W>::addVertex(V& v)
{

	// first, check if the inputted vertex is already in the graph (isVertex() function
		// returns -666 if it isn't (what we want), so if it returns anything else, then
		// this return -666 (vertex cannot be added since it already exists in graph)
	if (isVertex(v) != -666)
	{
		return -666;
	}

	// create a new temporary vertex object and set its "name" variable to input "v"
	vertex<V, W> newVertex;
	newVertex.name = v;

	// push it to the back of the graph's vector array, and increment num_of_verticies
	graph_array.push_back(newVertex);
	num_of_verticies++;

	// because the new vertex is always added to the end of the graph's array, the
		// "num_of_verticies" will always be its index in the array + 1, but to
		// satistify the "driverFunctions.cpp" definition, this has to return
		// 1 more than num_of_verticies:
	return (num_of_verticies + 1); 
}





/////////////////////////////////// deleteVertex //////////////////////////////
//
// function name      : deleteVertex
//
// purpose            : if a vertex is present in the graph, deletes it
//
// input parameters   : none
//
// output parameters  : one of type V
//
// return value       : a bool; true if added, false if not
//
///////////////////////////////////////////////////////////////////////////////



template< typename V, typename W >
bool Digraph<V, W>::deleteVertex(V& v)
{

	// create a temporary holder variable for the index of "v" in the graph's array
	int vertexIndex = isVertex(v);

	// if isVertex(v) returns -666, then "v" is not a vertex in the graph
	if (vertexIndex == -666)
	{
		return false;
	}

	// otherwise, vertex with name "v" was found in the graph's vertex array, so:
	else
	{

		// looping through each vertex in the graph (with a nested loop inside):
			// (currVertex is pass-by-reference as we will be mutating it inside)
		for (vertex<V, W> & currVertex : graph_array)
		{
			
			// intiialize a temporary list of edges 
			std::list< edge_representation<V, W> > newEdgeList;
			
			// (nested) looping thru each edge in the current vertex's edge list:
			for (edge_representation<V, W> currEdge : currVertex.edgeList)
			{
				// if the current edge's name isn't the one being removed, push
					// it into the new, temporary list
				if (currEdge.name != v)
				{
					newEdgeList.push_back(currEdge);
				}

			}

			// once nested loop ends, assign the new edge list, without any 
				// instances of the vertex being removed, to replace the 
				// current vertex's current edge list
			currVertex.edgeList = newEdgeList;
		}
		
		// once all instances of the vertex has been removed from every other
			// vertex's edge list, remove the actual vertex itself from the
			// graph's vector, decrement "num_of_verticies", and return "true"
		graph_array.erase(graph_array.begin() + vertexIndex);
		num_of_verticies--;
		return true;
	}
}





/////////////////////////////////// addUniEdge ////////////////////////////////
//
// function name      : addUniEdge
//
// purpose            : adds a uni-directional edge to the graph. If both 
//						edges present,inquires if the weight should be updated 
//						or not. Returns the location/index of the vertex at the 
//						end of the edge
//
// input parameters   : none
//
// output parameters  : two of type V 
//
// return value       : int; the location of the end of the edge
//
///////////////////////////////////////////////////////////////////////////////



template< typename V, typename W >
int Digraph<V, W>::addUniEdge(V& v1, V& v2, W& w)
{

	// if "isUniEdge" for v1 & v2 returns anything other than -666, then an edge
		// already exists between them
	if (isUniEdge(v1, v2) != -666)
	{
		return -666;
	}

	// if either "v1" or "v2" don't already exist in the graph (isVertex returns -666),
		// then use "addVertex()" to add the missing vertex/vertices
	if (isVertex(v1) == -666)
	{
		addVertex(v1);
	}
	if (isVertex(v2) == -666)
	{
		addVertex(v2);
	}

	// create the new edge object and assign it the name and weight inputted in parameter
	edge_representation<V, W> newEdge;
	newEdge.name = v2;
	newEdge.weight = w;

	// find the index of vertex "v1" in the graph array using "isVertex()", then push
		// the new edge into its edgeList
	graph_array[isVertex(v1)].edgeList.push_back(newEdge);

	// return the index of vertex "v2" in the graph array
	return isVertex(v2);
}






/////////////////////////////////// addBiDirEdge //////////////////////////////
//
// function name      : addBiDirEdge
//
// purpose            : adds a bi-directional edge to the graph
//
// input parameters   : none
//
// output parameters  : three; two of type V called v1 and v2 with one of 
//						type W called w
//
// return value       : an int; the location/index of the "end" of the edge, 
//						namely v2.
//
///////////////////////////////////////////////////////////////////////////////



template< typename V, typename W >
int Digraph<V, W>::addBiDirEdge(V& v1, V& v2, W& w)
{

	// first, check if there already exists a bi-directional edge between vertices
		// "v1" & "v2" in the graph, and if yes, return -666
	if (isBiDirEdge(v1, v2) != -666)
	{
		return -666;
	}

	// if either "v1" or "v2" don't already exist in the graph (isVertex returns -666),
	// then use "addVertex()" to add the missing vertex/vertices
	if (isVertex(v1) == -666)
	{
		addVertex(v1);
	}
	if (isVertex(v2) == -666)
	{
		addVertex(v2);
	}

	// checks if an edge already exists between the vertices (in each direction, individually)
		// and if there isn't (isUniEdge returns -666), then add an edge in that respective
		// direction with the parameterized weight
	if (isUniEdge(v1, v2) == -666)
	{
		addUniEdge(v1, v2, w);
	}
	if (isUniEdge(v2, v1) == -666)
	{
		addUniEdge(v2, v1, w);
	}

	// return the index of vertex "v2" in the graph array
	return isVertex(v2);
}





/////////////////////////////////// deleteUniEdge /////////////////////////////
//
// function name      : deleteUniEdge
//
// purpose            : deletes a uni-directional edge from the graph
//
// input parameters   : none
//
// output parameters  : three; two of type V( for the edges ) and one of 
//						type W for the weight
//
// return value       : a bool; true if successful delete, otherwise false
//
///////////////////////////////////////////////////////////////////////////////



template< typename V, typename W >
bool Digraph<V, W>::deleteUniEdge(V& v1, V& v2, W& w)
{

	// first, check if the SINGLE-directional edge already exists in the graph
	if (isUniEdge(v1, v2) == -666)
	{
		return false;
	}

	// else, if edge doesn't exist already in graph, then find the index of vertex
		// "v1" in the graph's vertex array and create a temporary edge list
	int indexOfv1 = isVertex(v1);
	std::list< edge_representation<V, W> > newEdgeList;
	
	// with the edge list of vertex "v1", loop through all of the edges:
	for (edge_representation<V, W> currEdge : graph_array[indexOfv1].edgeList)
	{
		// if the current edge is NOT directed to vertex "v2", push it into the temp edge list
		if (currEdge.name != v2)
		{
			newEdgeList.push_back(currEdge);
		}
	}
	
	// assign the new edge list (w/o any instances to "v2") to v1's edge list & return "true"
	graph_array[indexOfv1].edgeList = newEdgeList;
	return true;
}





/////////////////////////////////// deleteBiDirEdge ///////////////////////////
//
// function name      : deleteBiDirEdge
//
// purpose            : deletes a bi-directional edge grom the graph
//
// input parameters   : none
//
// output parameters  : three; two of type V( for the edges ) and one of 
//						type W for the weight
//
// return value       : a bool; true if successful delete, otherwise false
//
///////////////////////////////////////////////////////////////////////////////



template< typename V, typename W >
bool Digraph<V, W>::deleteBiDirEdge(V& v1, V& v2, W& w)
{

	// first, check if the BI-directional edge already exists in the graph (false if yes)
	if (isBiDirEdge(v1, v2) == -666)
	{
		return false;
	}

	// if the function makes it here (past the edge-case check above), then it can
		// be assumed that an edge exists in BOTH directions between v1 and v2,
		// so using "deleteUniEdge" in both directions will do the trick
	deleteUniEdge(v1, v2, w);
	deleteUniEdge(v2, v1, w);
	
	return true;
}





/////////////////////////////////// printDigraph //////////////////////////////
//
// function name      : printDigraph
//
// purpose            : prints the graph
//
// input parameters   : none
//
// output parameters  : none
//
// return value       : none
//
///////////////////////////////////////////////////////////////////////////////



template< typename V, typename W >
void Digraph<V, W>::printDigraph()
{


	typename std::list< edge_representation<V, W> >::iterator  it;


	for (int j = 0; j < num_of_verticies; j++)
	{
		cout << " \nfor the vertex " << graph_array[j].name << " we have the following edges : \n";

		for (it = graph_array[j].edgeList.begin(); it != graph_array[j].edgeList.end(); it++)
		{
			cout << " < " << graph_array[j].name << ", " << (*it).name << ", " << (*it).weight << " > " << endl;
		}

		cout << endl << " press enter to continue viewing the graph " << endl;
		_getche();
	}


	cout << endl << endl;
}





/////////////////////////////////// breadth ///////////////////////////////////
//
// function name      : breadth
//
// purpose            : performs a breadth first traversal of the graph starting 
//						at any user entered vertex
//
// input parameters   : one of type V
//
// output parameters  : none
//
// return value       : none
//
///////////////////////////////////////////////////////////////////////////////



template< typename V, typename W >
void Digraph<V, W>::breadth(V& start_vertex)
{

	// start by initializing an int var. to hold the starting vertex's index in the
		// graph's vertex array, and check if it's valid (-666 = invalid)
	int startingIndex = isVertex(start_vertex);
	if (startingIndex == -666)
	{
		cout << "\nVertex is not in the graph!!!\n\n";
		return;
	}

	// initialize a vector-array for "has this vertex already been visited?" and start it
		// off by pushing "false" into it for as many times as there are vertices in the
		// graph, such that the indices in it map to the indices in the graph's vertex array, 
	std::vector<bool> visited;
	for (int i = 0; i < num_of_verticies; i++)
	{
		visited.push_back(false);
	}
	
	// initialize a queue to hold the vertices (for BFT) & add the starting vertex to it
	std::queue< vertex<V, W> > vertexQueue;
	vertexQueue.push(graph_array[startingIndex]);
	visited[startingIndex] = true;	// also set the starting vertex to "visited"

	cout << "Breadth First Traversal of graph:";
	int counter = 1;	// for output formatting

	while (!vertexQueue.empty())
	{

		// formatting shenanigans to make the traversal printing look nice and beautifulll
			// (seeing how many digits are in the counter for the current iteration of
			// the loop, and subtracting that many from 5 spaces during output)
		int numSpaces = 5;
		int tempNum = counter;
		while (tempNum > 0)
		{
			numSpaces--;
			tempNum /= 10;
		}
		cout << "\n     " << counter << ")";
		for (int i = 0; i < numSpaces; i++)
		{
			cout << " ";
		}

		// find the current vertex's index in graph_array using "isVertex()", print the
			// vertex's name, and then pop it from the queue
		int currIndex = isVertex(vertexQueue.front().name);
		cout << graph_array[currIndex].name;
		vertexQueue.pop();

		// for each edge from this current vertex:
		for (edge_representation<V, W> currEdge  : graph_array[currIndex].edgeList)
		{

			// find the index in graph_array of the vertex on the other end w/ "isVertex()"
			int currEdgeIndex = isVertex(currEdge.name);

			// if the corresponding index in the "visited" array == false:
			if ( (currEdgeIndex != -666) && (visited[currEdgeIndex] == false) )
			{

				// then add that vertex on the other end of this current edge to
					// the vertex queue, and set it to "visited" (in visited[i] array)
				vertexQueue.push(graph_array[currEdgeIndex]);
				visited[currEdgeIndex] = true;

			}

		}

		// output formatting stuff
		counter++;
	}

	cout << "\n\n";

}//end function






/////////////////////////////////// depth /////////////////////////////////////
//
// function name      : depth
//
// purpose            : performs a depth first traversal of the graph starting 
//						at any user entered vertex
//
// input parameters   : one of type V
//
// output parameters  : none
//
// return value       : none
//
///////////////////////////////////////////////////////////////////////////////



template< typename V, typename W >
void Digraph<V, W>::depth(V& start_vertex)
{

	// start by initializing an int var. to hold the starting vertex's index in the
		// graph's vertex array, and check if it's valid (-666 = invalid)
	int startingIndex = isVertex(start_vertex);
	if (startingIndex == -666)
	{
		cout << "\nVertex is not in the graph!!\n\n";
		return;
	}

	// initialize a vector-array for "has this vertex already been visited?"
	std::vector<bool> visited;
	for (int i = 0; i < num_of_verticies; i++)
	{
		visited.push_back(false);
	}

	// initialize a STACK to hold the vertices (for DFT) & add the starting vertex to it
	std::stack< vertex<V, W> > vertexStack;
	vertexStack.push(graph_array[startingIndex]);

	cout << "Depth First Traversal of graph:";
	int counter = 1;	// for output formatting

	// while stack is NOT empty:
	while (!vertexStack.empty())
	{

		// create a temporary vertex variable for the current top of stack, then pop
			// it from the stack
		vertex<V, W> currVertex = vertexStack.top();
		vertexStack.pop();

		// set an int placeholder var. for the index of current vertex in graph's V-array
		int currIndex = isVertex(currVertex.name);

		// if the vertex was found in graph (!= -666) and NOT visited yet,
		if ( (currIndex != -666) && (visited[currIndex] == false) )
		{

			// formatting shenanigans [
			int numSpaces = 5;
			int tempNum = counter;
			while (tempNum > 0)
			{
				numSpaces--;
				tempNum /= 10;
			}
			cout << "\n     " << counter << ")";
			for (int i = 0; i < numSpaces; i++)
			{
				cout << " ";
			}
			// ]

			cout << graph_array[currIndex].name;
			counter++;

			// set current vertex to "visited"
			visited[currIndex] = true;

			// for every edge in the current vertex's edgeList:
			for (edge_representation<V, W> currEdge : graph_array[currIndex].edgeList)
			{

				// get the index, of the vertex on the other end of the edge, in the
					// graph's vertex array
				int currEdgeIndex = isVertex(currEdge.name);

				// if current edge's v2 is valid (!= -666) and has NOT been visited yet,
					// then push it into the stack
				if ( (currEdgeIndex != -666) && (visited[currEdgeIndex] == false) )
				{
					vertexStack.push(graph_array[currEdgeIndex]);
				}

			}

		}

	}

	cout << "\n\n";
}//end function




/////////////////////////////////// getOneVertex //////////////////////////////
//
// function name      : getOneVertex
//
// purpose            : queries user for an input vertex
//
// input parameters   : none
//
// output parameters  : one of type V, called v1
//
// return value       : none
//
///////////////////////////////////////////////////////////////////////////////



template< typename V, typename W >
void Digraph<V, W>::getOneVertex(V& v1)
{
	cout << " Please enter a vertex name  : ";
	cin >> v1;
}



/////////////////////////////////// getTwoVerticies ///////////////////////////
//
// function name      : getTwoVerticies
//
// purpose            : queries user for two input verticies
//
// input parameters   : none
//
// output parameters  : two of type V, called v1 and v2
//
// return value       : none
//
///////////////////////////////////////////////////////////////////////////////



template< typename V, typename W >
void Digraph<V, W>::getTwoVerticies(V& v1, V& v2)
{
	// formatting output messages to as shown from above in the "getOneVertex" func.
	cout << " Please enter the FIRST vertex name  : ";
	cin >> v1;
	cout << " Please enter the SECOND vertex name  : ";
	cin >> v2;
}





//////////////////////////// DepthFirstTraversal //////////////////////////////
//
// function name      : DepthFirstTraversal
//
// purpose            : traverses the graph in depth-first, but RECURSIVELY!
//
// input parameters   : one vertex (of type V), will be used in recursion
//
// output parameters  : none
//
// return value       : none
//
///////////////////////////////////////////////////////////////////////////////



template< typename V, typename W >
void Digraph<V, W>::DepthFirstTraversal(V& v)
{

	// initialize a STATIC int var. "depth" to keep track of the depth of the current
	// vertex in the graph (if function ends with depth == 0, then it runs cleanup stuff
	static int depth = 0;

	// start by initializing an int var. to hold the current vertex's index in the
		// graph's vertex array, and check if it's valid (-666 = invalid)
	int currIndex = isVertex(v);
	if (currIndex == -666)
	{
		cout << "\nVertex is not in the graph!!\n\n";
		if (depth > 0) {
			depth--;
		}
		return;
	}

	// initialize a STATIC vector-array for "is vertex visited?"
		// (subsequent recursive iterations will not recreate the vector)
		// (because it is static, every call can mutate the same version of it)
		// (at the end of the first call, once all recursions are completed, clear it)
	static std::vector<bool> visited;

	// check if this is the first iteration of the function (vector "visited" is empty),
		// and if so, initialize all the values in "visited" to false
	if (visited.empty() == true)
	{
		for (int i = 0; i < num_of_verticies; i++)
		{
			visited.push_back(false);
		}
		// (and print the header text)
		cout << "RECURSIVE Depth First Traversal of graph:";
	}

	// also init. another one for output formatting (e.g. "1)"  "2)"  "3)" etc.)
	static int counter = 1;	


	// if the current vertex has NOT been visited as of this iteration:
	if ((currIndex != -666) && (visited[currIndex] == false))
	{

		// formatting shenanigans [
		int numSpaces = 5;
		int tempNum = counter;
		while (tempNum > 0)
		{
			numSpaces--;
			tempNum /= 10;
		}
		cout << "\n     " << counter << ")";
		for (int i = 0; i < numSpaces; i++)
		{
			cout << " ";
		}
		// ]

		// now print out the current (unvisited) vertex (for trace)
		cout << graph_array[currIndex].name;
		counter++;

		// set current vertex to "visited"
		visited[currIndex] = true;

		// RECURSIVELY LOOP for every edge from the current vertex:
		for (edge_representation<V, W> nextVertex : graph_array[currIndex].edgeList)
		{
			depth++;	// increment "depth" tracker var. (we're going deeper!)
			DepthFirstTraversal(nextVertex.name);	// recurse USING next vertex
			// (it's depth-first, so it'll return back here and go to its sibling!!)
		}

	}

	// once recursion finishes and comes back up to this vertex (no more unvisited 
		// vertices deeper past this point):

	// check if "depth" == 0 (if true, then recursion has ended for the FIRST starting
		// vertex, so now clean up variables and objects for future reuse of this function)
	if (depth == 0)
	{
		cout << "\n\n";

		counter = 1;	// reset "counter" 
						// ("depth" doesn't need to be reset if back at 0)
		visited.clear();	// clear the "visited" vector for future reuse
	}
	else
	{
		depth--;	// otherwise, decrement "depth" (returns by a level as recursion ends)
	}

	return;		// return up a level-of-call
}



///////////////////////////////// Prim's MST //////////////////////////////////
//
// function name      : mst
//
// purpose            : finds the MST of the graph using Prim's Algo.
//						(watch out for the DIRECTIONS of edges)
//
// input parameters   : one vertex (of type V)
//
// output parameters  : none
//
// return value       : none
//
///////////////////////////////////////////////////////////////////////////////



template< typename V, typename W >
void Digraph<V, W>::mst(V& v)
{

	// start by initializing an int var. to hold the starting vertex's index in the
		// graph's vertex array, and check if it's valid (-666 = invalid)
	int startVertex = isVertex(v);
	if (startVertex == -666)
	{
		cout << "\nVertex is not in the graph!!\n\n";
		return;
	}

	// other initializations:

	// max value of type "W" to represent infinity (e.g. 2147483647 for int)
	W infinity = std::numeric_limits<W>::max();

	// "W" type var. to hold the MST's combined total weight
		// ("{}" assigns it the default value of the "W" type, e.g. 0 if W = int)
	W totalWeight{};

	// three vector-arrays:
		// component = true if vertex is in the MST, false otherwise
		// distance = shortest known edge weight from the MST to vertex 
		// neighbor = index of the MST's vertex with the respective distance
	std::vector<bool> component;
	std::vector<W> distance;
	std::vector<int> neighbor;

	// also initialize three vectors to store each MST edge (to print which vertex
		// is connected to which vertex at the end of function)
	std::vector<int> mstStart;
	std::vector<int> mstEnd;
	std::vector<W> mstEdgeWeight;

	// initialize the vectors component, distance and neighbor (for every vertex)
		// to begin: "visited" = false, distance = INF, neighbor = starting vertex
	for (int w = 0; w < num_of_verticies; w++)
	{
		component.push_back(false);
		distance.push_back(infinity);
		neighbor.push_back(startVertex);
	}

	// set the starting distances from "startVertex" using its adjacency list:
	distance[startVertex] = W{};
	// loop through for each edge from the starting vertex
	for (edge_representation<V, W> edge : graph_array[startVertex].edgeList)
	{

		// get the index of the current edge within the graph_array
		int nextIndex = isVertex(edge.name);

		// if the vertex at the other end of this current edge is valid (!= -666):
			// (and doesn't direct towards itself)
		if ((nextIndex != -666) && (nextIndex != startVertex))
		{

			// and the distance from the starting vertex to this other vertex
				// is less than the previously-lowest distances (first iteration
				// is infinity, which is the integer limit if "W" = int):
			if (edge.weight < distance[nextIndex])
			{
				// then set the distance of that next vertex from the starting
					// vertex to the current edge's weight
				distance[nextIndex] = edge.weight;
			}

		}

	}

	// now add the starting vertex to the MST ("component" array)
	component[startVertex] = true;

	cout << "\nMST beginning at " << graph_array[startVertex].name << ":\n";

	// print the first trace of component + distance + neighbor arrays (initializations)
		// (cout's "width" member function used for formatting equal spacing)
		// (and "setf" w/ "ios::left" function used to start strings from left side of area)
	cout << "\n----- Initialization -----\n";
	cout.setf(ios::left);

	cout.width(20); 
	cout << "Vertex";

	cout.width(10); 
	cout << "Component";

	cout.width(10); 
	cout << "Distance";

	cout << "Neighbor\n\n";

	// looping through for each vertex in the (non-MST) graph:
	for (int i = 0; i < num_of_verticies; i++)
	{
		// for each row in output (tracing):

		// output the vertex name
		cout.width(20); 
		cout << graph_array[i].name;

		// using a tenary operator, output if the vertex is already in the MST yet
		cout.width(10); 
		cout << (component[i] ? "True" : "False");

		// output "INF" if curr. vertex has no shortest path from the MST discovered yet,
			// or else the weight of the shortest edge from MST to curr. vertex
		cout.width(10);
		if (distance[i] == infinity)
		{
			cout << "INF";
		}
		else
		{
			cout << distance[i];
		}

		// then output the name of its neighboring vertex (with that lowest weight, if so)
		cout << graph_array[neighbor[i]].name << "\n";
	}
	// disable the left-side formatting for output
	cout.unsetf(ios::left);

	// clear the "enter" already left in the cin (for trace printing later)
	cout << "\n";
	cin.get();
	cout << "\n";


	// outermost loop: add a vertex to the MST on each iteration (if possible)
		// (starts at i = 1 since the first vertex from the start vertex is already found)
	for (int i = 1; i < num_of_verticies; i++)
	{
		// initialize two vars. "nextVertex" and "min":
		int nextVertex = -666;	// index of next vertex to add
		W min = infinity;		// smallest distance found so far on this pass

		// looping through each vertex in the graph_array:
		// find the next unvisited vertex (!component[w]) with the least distance[w]
		for (int w = 0; w < num_of_verticies; w++)
		{
			// if the vertex is unvisited ("false" at its index in "component"),
			if (!component[w])
			{
				// and its distance from the MST is less than the current "min":
				if (distance[w] < min)
				{
					// then set "nextVertex" to its index ("w") and "min" to its distance
					nextVertex = w;
					min = distance[w];
				}
			}
		}

		// if a new, valid edge was found (not already in MST): 
		if (min < infinity)
		{

			// mark nextVertex as visited (put in the chosen edge into the MST),
			component[nextVertex] = true;
			// increase the current totalWeight of the MST,
			totalWeight += distance[nextVertex];
			// and add that edge (alongside its ending & starting vertices) to the
				// "mstStart", "mstEnd" and "mstEdgeWeight" arrays (for final output)
			mstStart.push_back(neighbor[nextVertex]);
			mstEnd.push_back(nextVertex);
			mstEdgeWeight.push_back(distance[nextVertex]);

			// now, update "distance" & "neighbor" for unvisited vertices adjacent 
				// to nextVertex:

			// loop through each edge in the nextVertex's list of edges:
			for (edge_representation<V, W> edge : graph_array[nextVertex].edgeList)
			{
				// get the index of the vertex on other end of curr. edge in graph_array,
				int w = isVertex(edge.name);

				// and if that vertex is not yet visited AND its index is valid,
				if ((w != -666) && (!component[w]))
				{
					// AND its weight/distance is less than the previously-lowest
						// weight/distance from the MST to the vertex "w":
					if (edge.weight < distance[w])
					{
						// then update the "distance" & "neighbor" vals. of index "w"
						distance[w] = edge.weight;
						neighbor[w] = nextVertex;
					}
				}

			}


			// now, print current trace of the three arrays:
				// (uses same formatting as in initialization trace)
			cout << "\n----- Iteration " << i << " -----\n";
			cout.setf(ios::left);

			// loop through each vertex in (non-MST) graph, printing out curr. info:
			for (int w = 0; w < num_of_verticies; w++)
			{
				cout.width(20); cout << graph_array[w].name;
				cout.width(10); cout << (component[w] ? "True" : "False");
				cout.width(10);
				if (distance[w] == infinity)
				{
					cout << "INF";
				}
				else
				{
					cout << distance[w];
				}
				cout << graph_array[neighbor[w]].name << "\n";
			}
			cout.unsetf(ios::left);
			// wait for user to press enter before moving on with program (for trace printing)
			cout << "\nPress enter to continue...";
			cin.get();
			cout << "\n";
		}

		// otherwise (if "min" still equals infinity), then no remaining vertex that
			// has not yet been visited has an edge from the MST to it
		// By definition of MSTs, a graph with disconnected vertices (such that not all
			// vertices can be connected together) cannot have a PROPER MST found for it. 
		// Thus, at the end of this loop to find the next vertex in the MST, if the
			// "min" is still the max value of type "W" as it was initialized to (infinity), 
			// then no next vertex could be found for the MST despite the loop 
			// (until the # of vertices in the graph) has not ended yet, meaning a 
			// vertex cannot be reached.
		else
		{
			// then if so, break out of the entire outer loop:
			break;
		}

	}	// end of outermost loop (that adds a vertex to the MST on each iteration)


	// check whether every vertex in the graph is now also in the MST
		// (if even one vertex was not marked as "visited" and added, fullMST = false)
	bool fullMST = true;
	for (int w = 0; w < num_of_verticies; w++)
	{
		if (!component[w])
		{
			fullMST = false;
		}
	}

	// if not fully complete MST, then print an error and return from function early
	if (fullMST == false)
	{
		cout << "\n\nERROR! Either not every vertex in this graph can be reached by the MST,\n"
			<< "OR this starting vertex has no edges directed out from it.\n\n";
		return;
	}


	// FINAL OUTPUTS: (connections in the MST) and the MST's (total weight):
	cout << "\n------------- RESULTING MST -------------\n";

	// if "mstStart" array is empty, then no edges were added to the MST
	if (mstStart.empty())
	{
		cout << "The MST for this graph has no edges added into it.\n";
	}
	// otherwise:
	else
	{
		// loop through for each index in "mstStart" (thus the other
			// two arrays as well, by definition)
		for (int i = 0; i < mstStart.size(); i++)
		{
			cout << "(" << graph_array[mstStart[i]].name << ", "
				<< graph_array[mstEnd[i]].name << ")\n"
				<< "Weight:  " << mstEdgeWeight[i] << "\n";
		}
	}

	// output the MST's total weight
	cout << "\nTotal weight of the MST:   " << totalWeight << "\n\n";

}



/////////////////////////// Ford's Shortest Path //////////////////////////////
//
// function name      : FordShortestPaths
//
// purpose            : finds the shortest path from one vertex to all others
//						using Bellman-Ford's algorithm (works with negative
//						edge weights)
//
// input parameters   : one vertex (of type V)
//
// output parameters  : none
//
// return value       : none
//
///////////////////////////////////////////////////////////////////////////////



template< typename V, typename W >
void Digraph<V, W>::FordShortestPaths(V& v)
{
	
	// start by getting (and checking) index of the starting (source) vertex, "v"
	int startVertex = isVertex(v);
	if (startVertex == -666)
	{
		cout << "\nVertex is not in the graph!!\n\n";
		return;
	}


	// other initializations:

	// max value of type "W" to represent infinity (e.g. 2147483647 for int)
	W infinity = std::numeric_limits<W>::max();


	// init. a vector of type "W" (the weights) for all curr. edge-weights from the
		// starting vertex "v" (the total weight of the current-best found path)
	std::vector<W> currDist;

	// and then final init. of the vector means starting every distance as infinity
		// (for every vertices in the graph)
	for (int i = 0; i < num_of_verticies; i++)
	{
		currDist.push_back(infinity);
	}
	// except the starting vertex, whose distance to itself = 0 ("W{}" gets the default value
		// of the weights' data type, "W", e.g. defaults for: int = 0, double = 0.0, etc.)
	currDist[startVertex] = W{};


	// init. an integer vector-array to hold the index of the previous (predecessor) vertex
		// for each individual vertex along the shortest paths (SP) from the starting vertex
	std::vector<int> prevVertex;

	// and then init. each index (for the total # of vertices) to -666 (no prev. vertex yet)
	for (int i = 0; i < num_of_verticies; i++)
	{
		prevVertex.push_back(-666);
	}

	// init. an integer queue "toBeChecked" and push the start vertex's index into it
	std::queue<int> toBeChecked;
	toBeChecked.push(startVertex);

	// init. an int vector "queueCount" to count the # of times a vertex has been pushed into
		// the "toBeChecked" queue, starting the starting vertex off at 1
		// (this is used to stop the infinite looping of cycles w/ negative edge-weights)
	std::vector<int> queueCount;
	for (int i = 0; i < num_of_verticies; i++)
	{
		queueCount.push_back(0);
	}
	queueCount[startVertex] = 1;

	// finally, init. a boolean vector-array for whether or not a vertex is currently waiting
		// in the queue already, and set the starting vertex to "true" (in queue right now)
	std::vector<bool> alrInQueue;
	for (int i = 0; i < num_of_verticies; i++)
	{
		alrInQueue.push_back(false);
	}
	alrInQueue[startVertex] = true;
	

	// printing stuff

	cout << "\nShortest paths from " << graph_array[startVertex].name << ":\n";

	// print the initializations of vertex + weight of current SP from source vertex + previous
		// vertex ("width" & "setf(ios::left)" for actually readable formatting)
	cout << "\n--------------- Initialization ---------------\n";
	cout.setf(ios::left);

	cout.width(20);
	cout << "Vertex";

	cout.width(15);
	cout << "Path Weight";

	cout.width(20);
	cout << "Previous";
	cout << "\n\n";

	// looping through for each vertex in the graph:
	for (int i = 0; i < num_of_verticies; i++)
	{
		// for each row in output (tracing):

		// output the vertex name
		cout.width(20);
		cout << graph_array[i].name;

		// output the total edge-weight of the SP from source to curr. vertex
			// (if it's == infinity, then output "INF")
		cout.width(15);
		if (currDist[i] == infinity)
		{
			cout << "INF";
		}
		else 
		{
			cout << currDist[i];
		}

		// output the name of the previous vertex this current vertex follows in the SP
			// (if prevVertex[i] is NOT == -666, then there is currently a previous vertex
			// for this vertex (along SP), so thus print out that previous vertex's name)
		if (prevVertex[i] != -666)
		{
			cout.width(20);
			cout << graph_array[prevVertex[i]].name;
		}

		cout << "\n";

	}
	// disable the left-side formatting for output
	cout.unsetf(ios::left);

	// clear the "enter" already left in the cin (for trace printing later)
	cout << "\n";
	cin.get();
	cout << "\n";

	
	// initialize an integer var. that will be constantly changed in the following loop 
	int indexOfCurrV = 0;
	// and another one for trace printing (keeping track of iteration)
	int iteration = 1;

	// now, all initializations are complete, so continue with the actual SP finding:

	// while the "toBeChecked" queue is not empty (begins with starting vertex's index in it)
	while (!toBeChecked.empty())
	{

		// get the index (from graph_array) of the current vertex being checked (in queue) 
		indexOfCurrV = toBeChecked.front();
		toBeChecked.pop();	// and pop that
		// and set that vertex to "not currently in queue anymore" ("false" in "alrInQueue")
		alrInQueue[indexOfCurrV] = false;

		// for each edge directed FROM this vertex currently being checked:
		for (edge_representation<V, W> edge : graph_array[indexOfCurrV].edgeList)
		{

			// get the index (from graph_array) of the adjacent vertex on other side of edge
			int indexOfAdjV = isVertex(edge.name);

			// if the combined weight of the SP to this currently-being-checked vertex AND this
				// new edge is LESS THAN the edge-weight of the previously-found SP from the 
				// source (startVertex) to this adjacent vertex, then:
			if ( ((currDist[indexOfCurrV] != infinity) && (indexOfAdjV != -666)) 
				&& (currDist[indexOfAdjV] > (currDist[indexOfCurrV] + edge.weight)) )
			{
				// that adjacent vertex now has a new SP from the source vertex, so:
				
				// update the SP distance (edge-weight) of adjacent vertex
				currDist[indexOfAdjV] = (currDist[indexOfCurrV] + edge.weight);
				// update the previous-vertex (its index) of adjacent vertex
				prevVertex[indexOfAdjV] = indexOfCurrV;

				// and if this adjacent vertex is not already in the "to-check" queue:
				if (alrInQueue[indexOfAdjV] == false) {

					// push the index of this adjacent vertex into the queue
						// (NOTE: this will NOT lead to infinite loops since this push
						// happens ONLY IF a new SP is found with this edge,
						// UNLESS a negative-weight cycle exists (see below) )
					toBeChecked.push(indexOfAdjV);

					// and also set this adj. vertex to "currently in queue"
					alrInQueue[indexOfAdjV] = true;

					// increment the counter for the # of times this adjacent vertex has
						// been pushed into the "to-check" queue:
					queueCount[indexOfAdjV]++;
					// and if that count surpasses the total # of vertices in the graph, then,
						// by definition of Bellman-Ford's algorithm, shortest paths cannot be
						// fully found in this graph (from this starting vertex) due to 
						// negative-weight cycles, so return an error and quit function:
					if (queueCount[indexOfAdjV] >= num_of_verticies)
					{
						cout << "\nError: A negative-weight cycle was found in the graph!\n\n";
						return;
					}

				}

			}

		}	// end of "for each edge from currently-being-checked vertex" loop


		// print the current iteration's trace of vertex + weight of current SP from source
			// vertex + previous vertex ("width" & "setf(ios::left)" for readable formatting)
		cout << "\n--------------- Iteration " << iteration << " ---------------\n\n";
		cout.setf(ios::left);

		// looping through for each vertex in the graph:
		for (int i = 0; i < num_of_verticies; i++)
		{
			// for each row in output (tracing):

			// output the vertex name
			cout.width(20);
			cout << graph_array[i].name;

			// output the total edge-weight of the SP from source to curr. vertex
				// (if it's == infinity, then output "INF")
			cout.width(15);
			if (currDist[i] == infinity)
			{
				cout << "INF";
			}
			else
			{
				cout << currDist[i];
			}

			// output the name of the previous vertex this current vertex follows in the SP
				// (if prevVertex[i] is NOT == -666, then there is currently a previous vertex
				// for this vertex (along SP), so thus print out that previous vertex's name)
			if (prevVertex[i] != -666)
			{
				cout.width(20);
				cout << graph_array[prevVertex[i]].name;
			}

			cout << "\n";

		}
		// disable the left-side formatting for output
		cout.unsetf(ios::left);

		// wait for user to press enter before moving on with program (for trace printing)
		cout << "\nPress enter to continue...";
		cin.get();
		cout << "\n";

		iteration++;	// increment "iteration" var.
		
	}	// end of "while 'to-check' queue is NOT empty" loop (until all SPs have been found)

	cout << "\n\n";


	// printing of final SPs:
	cout << "Final shortest paths from " << graph_array[startVertex].name << ":\n\n";
	
	// loop for each vertex:
	for (int i = 0; i < num_of_verticies; i++)
	{

		// if current index "i" is the starting vertex's index, then skip this entire iteration
		if (i == startVertex)
		{
			continue;
		}

		// if vertex at current index "i" has an SP weight of infinity still, then it
			// cannot be reached from the starting vertex
		if (currDist[i] == infinity)
		{
			cout << graph_array[i].name << " is unreachable from "
				<< graph_array[startVertex].name << "!\n\n";
		}
		// otherwise:
		else {

			// create a stack to keep track of the vertices along the SP from the starting
				// vertex to the vertex at index "i" as we backtrack the previous vertices
			std::stack<int> pathIndicesStack;
			// also create an int var. "currIndex" that will be used to iterate through
				// the previous vertices back to the starting vertex (init. to "i")
			int currIndex = i;
			// while the vertex at the curr. index has a previous vertex along its SP
				// (the prevVertex's index =/= -666, where -666 is what every vertex's
				// prev. vertex index was initialized to):
			while (prevVertex[currIndex] != -666)
			{
				// push the vertex at the curr. index into the stack
				pathIndicesStack.push(currIndex);
				// and reassign the "currIndex" to be the previous vertex's index
				currIndex = prevVertex[currIndex];
			}

			cout << graph_array[startVertex].name;	  // print the starting vertex

			// while the stack is NOT empty, print the vertex along the SP to the
				// vertex at index "i", popping the vertex from the stack each time:
			while (!pathIndicesStack.empty())
			{
				cout << " ---> " << graph_array[pathIndicesStack.top()].name;
				pathIndicesStack.pop();
			}

			// print the combined edge-weight of the SP (already stored in "currDist")
			cout << "\n(Weight: " << currDist[i] << ")\n\n";

		}

	}

	cout << "\n";

}



#endif






// old mst() function

//template< typename V, typename W >
//void Digraph<V, W>::mst(V& v)
//{
//
//	// start by initializing an int var. to hold the current vertex's index in the
//		// graph's vertex array, and check if it's valid (-666 = invalid)
//	int currIndex = isVertex(v);
//	if (currIndex == -666)
//	{
//		cout << "\nVertex is not in the graph!!\n\n";
//		return;
//	}
//	
//	// other initializions:
//
//	// "W" type var. to hold the MST's combined total weight 
//		// ("{}" assigns it the default value of the "W" type, e.g. 0 if W = int)
//	W totalWeight{};
//
//	// vector-array for "has this vertex already been visited yet?"
//		// (initialize every bool to "false" first)
//	std::vector<bool> visited;
//	for (int i = 0; i < num_of_verticies; i++)
//	{
//		visited.push_back(false);
//	}
//
//	// initialize a temporary vector-array of VERTICES for selecting the next edge & vertex 
//		// from the current MST's visited vertices (the vertices in the current MST)
//	std::vector< vertex<V, W> > currMST;
//
//	// add starting vertex to the "visited?" & current MST vectors
//	visited[currIndex] = true;
//	currMST.push_back(graph_array[currIndex]);
//
//	cout << "\nMST:\n\n";
//
//	// finally, begin looping for finding the MST:
//
//	// outermost loop: loop for the # of vertices in graph, ignoring the starting vertex
//		// (each iteration of this loop adds a new vertex to the current MST)
//	for (int i = 1; i < num_of_verticies; i++)
//	{
//		
//		// initialize a var. of type "V" (the vertex name) for the starting vertex in the
//			// edge of the next vertex to be found in the MST
//		V currBeginVertex;
//		
//		// initialize two vars. for the current lowest-weight edge from visited vertices
//			// ("currLowestWeight" is initialized to the max value of "W" type using 
//			// C++'s <limits> header, e.g. for W = int, currLowestWeight = 2147483647)
//		W currLowestWeight = std::numeric_limits<W>::max();
//		int indexOfcurrLW = 0;
//		
//		// first-degree nested loop: loop thru each already-visited vertex in current MST
//		for (vertex<V, W> MSTVertex : currMST)
//		{
//			
//			// second-degree nested loop: loop through each edge in the current
//				// already-visited vertex's list of edges
//			for (edge_representation<V, W> edge : MSTVertex.edgeList)
//			{
//				
//				// if vertex on other side of current edge has NOT been visited yet:
//				if ( (isVertex(edge.name) != -666) && (visited[isVertex(edge.name)] == false) )
//				{
//					// and the current edge's weight is the next lowest weight 
//						// currently in the MST:
//					if (edge.weight < currLowestWeight)
//					{
//
//						// then set the new, historic currLowestWeight to be this
//							// current edge's weight
//						currLowestWeight = edge.weight;
//
//						// and also get the index of the vertex on the end of this edge
//						indexOfcurrLW = isVertex(edge.name);
//
//						// and set "currBeginVertex" to the current visited vertex's name
//						currBeginVertex = MSTVertex.name;
//
//					}
//
//				}
//
//			}	// end of second-degree nested loop (edges from current visited-vertex)
//
//		}	// end of first-degree nested loop (visited vertices in the current MST)
//
//
//		// By definition of MSTs, a graph with any disconnected vertices (such that not
//			// all vertices can be connected together) cannot have an MST found for it. 
//		// Thus, at the end of this loop to find the next vertex in the MST, if the
//			// "currLowestWeight" is still the max value of type "W" as it was
//			// initialized to (treat this as infinity), then no next vertex could be
//			// found for the MST despite the loop (until the # of vertices in the
//			// graph) has not ended yet, meaning a vertex cannot be reached. (Error if so.)
//		if (currLowestWeight == std::numeric_limits<W>::max())
//		{
//			cout << "Error! An MST cannot be found from either this graph or "
//				<< "this starting vertex.\n\n\n";
//			return;
//		}
//
//		// else, if above edge-case is succeeded through, continue as expected:
//
//		// set the next vertex to visited and add it to the curr. MST's array of vertices
//		visited[indexOfcurrLW] = true;
//		currMST.push_back(graph_array[indexOfcurrLW]);
//
//		// add this new edge in the MST to the total weight counter
//		if (currLowestWeight < std::numeric_limits<W>::max())
//		{
//			totalWeight += currLowestWeight;
//		}
//
//		// output the new edge in the MST, with its starting & ending vertices + weight
//		cout << "(" << currBeginVertex << ", " << graph_array[indexOfcurrLW].name << ")\n"
//			<< "Weight:  " << currLowestWeight << "\n";
//
//
//	}	// end of outermost loop (loop for the # of vertices in the graph)
//
//
//	cout << "Total weight of the MST:   " << totalWeight << "\n\n";
//
//}
