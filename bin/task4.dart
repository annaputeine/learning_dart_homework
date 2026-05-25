int divide ({required int a, required int b})
{
  if (b==0){ return 0;} // technically should be throw error
  return a~/b;
}