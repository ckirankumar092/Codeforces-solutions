#include<iostream>
#include<iomanip>
using namespace std;
int main(){
    int n;
    cin >> n;
    int arr[100],sum=0;
    for(int i=0;i<n;i++){
        cin >> arr[i];
        sum+=arr[i];
    }
    double avg = (double)sum / n;
    cout << fixed << setprecision(12) <<avg << endl;
}