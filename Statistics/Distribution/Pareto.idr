module Statistics.Distribution.Pareto

import Statistics.Distribution.GSL
import System.FFI

||| Sample from Pareto distribution
%foreign "C:gsl_ran_pareto,libgsl"
gsl_pareto_c : (seed : AnyPtr) -> (shape : Double) -> (scale : Double) -> PrimIO Double

export
gsl_pareto : (shape : Double) -> (scale : Double) -> GslRng -> IO Double
gsl_pareto a b (MkGslRng seed) = primIO (gsl_pareto_c seed a b)

||| Compute PDF from Pareto distribution
%foreign "C:gsl_ran_pareto_pdf,libgsl"
gsl_pareto_pdf_c : (obs : Double) -> (shape : Double) -> (scale : Double) -> Double

export
gsl_pareto_pdf : (shape : Double) -> (scale : Double) -> (obs : Double) -> Double
gsl_pareto_pdf a b y = gsl_pareto_pdf_c y a b

||| Sample from Pareto distribution using inverse CDF. It must hold that '0 < r < 1'.
%foreign "C:gsl_cdf_pareto_Pinv,libgsl"
gsl_pareto_cdf_inv_c : (r : Double) -> (shape : Double) -> (scale : Double) -> Double

export
gsl_pareto_cdf_inv : (shape : Double) -> (scale : Double) -> (r : Double) -> Double
gsl_pareto_cdf_inv a b r = gsl_pareto_cdf_inv_c r a b
