#include "queue.h"
#include <iostream>
template <class T>
Queue<T>::Queue() {
    front_=NULL;
    back_=NULL;
    length=0;
}

template <class T>
Queue<T>::Queue(Queue &other) {
    front_=NULL;
    back_=NULL;
    length=0;

    Node<T> *current=other.front_;
    while (current!=NULL){
        T* newT=new T(*(current->ptr));
        push(newT);
        current=current->get_next();
    }
}

template <class T>
Queue<T>::~Queue() {
    while(front_!=NULL){
        Node<T> *temp=front_;
        front_=front_->get_next();
        delete temp;
    }
    back_=NULL;
    length=0;
}

template <class T>
Queue<T> &Queue<T>::operator=(Queue &other) {
    if(this==&other){
        return *this;
    }
    while(front_!=NULL){
        Node<T> *temp=front_;
        front_=front_->get_next();
        delete temp;
    }
    back_=NULL;
    length=0;

    Node<T> *current=other.front_;
    while(current!=NULL){
        T *newT=new T(*(current->ptr));
        push(newT);
        current=current->get_next();
    }
    return *this;
}

template <class T>
int Queue<T>::get_size() const {
    return length;
}

template <class T>
void Queue<T>::push(T *t) {
    if(t==NULL)return;
    Node<T> *newnode=new Node<T>(t);
    if(back_==NULL){
        front_=newnode;
        back_=newnode;
    }
    else{
        back_->set_next(newnode);
        back_=newnode;

    }
    length++;
}

template <class T>
void Queue<T>::push(Node<T> *n) {
    if(n==NULL){return;}
    n->set_next(NULL);
    if(back_==NULL){
        front_=n;
        back_=n;
    }
    else{
        back_->set_next(n);
        back_=n;
    }
    length++;
}

template <class T>
Node<T> *Queue<T>::pop() {
    if(front_==NULL){
        return NULL;
    }
    Node<T> *tmp=front_;
    front_=front_->get_next();

    if (front_==NULL){
        back_=NULL;
    }
    length--;
    tmp->set_next(NULL);
    return tmp;
}
template <class T>
//逆序输出
void Queue<T>::printreverse(Node<T> *n) const{
    Node<T> *tmp=n;
    if(n==NULL) return;
    printreverse(n->get_next());
    tmp->print();
}


template <class T>
void Queue<T>::print() {
    if(front_==NULL){
        std::cout<<"END"<<std::endl;
    }
    else{
        printreverse(front_);
        std::cout<<"END"<<std::endl;
    }
}
