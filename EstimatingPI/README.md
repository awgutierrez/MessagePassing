# run the mpi scripts as follows

```
$ ~/.julia/bin/mpiexecjl --project=$(cd ../ && pwd) -n 10 julia PI_simple.jl
```

```
$ ~/.julia/bin/mpiexecjl --project=$(cd ../ && pwd) -n 10 julia PI_compact.jl
```
