#!/bin/bash

as $1
ld -o a a.out
rm a.out
