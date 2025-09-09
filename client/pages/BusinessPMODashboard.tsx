import React from "react";
import { useAuth } from "@/contexts/AuthContext";
import { useData } from "@/contexts/DataContext";
import { Card, CardHeader, CardTitle, CardContent } from "@/components/ui/card";
import { Button } from "@/components/ui/button";
import { Lightbulb, CheckCircle, AlertCircle } from "lucide-react";

const BusinessPMODashboard: React.FC = () => {
  const { user } = useAuth();
  const { ideas = [], refreshData, isLoading } = useData();

  if (!user || user.role !== "Business PMO") {
    return (
      <div className="min-h-screen flex items-center justify-center">
        <Card className="w-full max-w-md">
          <CardHeader className="text-center">
            <AlertCircle className="w-12 h-12 text-red-500 mx-auto mb-4" />
            <CardTitle>Access Denied</CardTitle>
            <div className="text-xs text-muted-foreground">Business PMO access required.</div>
          </CardHeader>
        </Card>
      </div>
    );
  }

  return (
    <div className="space-y-6">
      <div className="flex items-center justify-between">
        <h1 className="text-3xl font-bold">Business PMO Dashboard</h1>
        <Button variant="outline" size="sm" onClick={() => refreshData(user.id)}>
          Refresh
        </Button>
      </div>
      <Card>
        <CardHeader>
          <CardTitle className="flex items-center gap-2">
            <Lightbulb className="w-5 h-5" />
            Ideas Assigned to You
          </CardTitle>
        </CardHeader>
        <CardContent>
          <div className="space-y-3">
            {isLoading ? (
              <div>Loading...</div>
            ) : (
              ideas
                .filter((idea: any) => idea.assigned_to_pmo === user.id)
                .map((idea: any) => (
                  <div key={idea.id} className="flex items-center justify-between p-3 border rounded">
                    <div>
                      <div className="font-medium">{idea.title}</div>
                      <div className="text-xs text-muted-foreground">{idea.status}</div>
                    </div>
                    <CheckCircle className="w-5 h-5 text-green-500" />
                  </div>
                ))
            )}
          </div>
        </CardContent>
      </Card>
    </div>
  );
};

export default BusinessPMODashboard;
