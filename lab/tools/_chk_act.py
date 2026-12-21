import pathlib, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import activation
print("FILE:", activation.__file__)
print("DIR:", [x for x in dir(activation) if not x.startswith("_")])
