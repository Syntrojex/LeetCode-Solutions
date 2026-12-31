#include<iostream>
#include<queue>
using namespace std;

void reverseQueue(queue<int>&q)
{
	if (q.empty())
	{
		return;
	}

	int value = q.front();
	q.pop();
	reverseQueue(q);
	q.push(value);
}

int main()
{
	queue<int> q;
	q.push(10);
	q.push(20);
	q.push(30);
	q.push(40);
	q.push(50);

	cout << "Reversed: ";
	reverseQueue(q);

	while (!q.empty())
	{
		int value = q.front();
		cout << value << " ";
		q.pop();
	}

	return 0;
}
