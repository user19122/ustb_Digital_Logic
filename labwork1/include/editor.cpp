#include "stack.h"
#include "queue.h"
#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <string>

Stack<std::string> *history;

Stack<std::string> *tmp;

int resume();
int undo();


int resume() {
    if(tmp==NULL){
        tmp=new Stack<std::string>();
        return 0;
    }

    Node<std::string> *node=tmp->pop();
    if(node==NULL){
        return 0;
    }

    if(history==NULL){
        history=new Stack<std::string>();
        return 0;
    }
    history->push(node);
    return 1;
}

int undo() {
    if(history==NULL){
        history=new Stack<std::string>();
        return 0;
    }
    Node<std::string> *node=history->pop();
    if(node==NULL){
        return 0;
    }

    if(tmp==NULL){
        tmp=new Stack<std::string>();
        return 0;
    }

    tmp->push(node);
    return 1;
}
