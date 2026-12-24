using System;
using System.Linq;
using System.Reflection;
using NUnit.Framework;

namespace NonServiam.Core.Tests
{
    /// <summary>
    /// Guards the project's main rule: Core never depends on Unity.
    /// See docs/decisions/0001-core-without-unity.md.
    /// </summary>
    public sealed class ArchitectureTests
    {
        [Test]
        public void Core_does_not_reference_Unity()
        {
            Assembly core = Assembly.Load("NonServiam.Core");

            string[] unityReferences = core.GetReferencedAssemblies()
                .Select(reference => reference.Name)
                .Where(name => name.StartsWith("Unity", StringComparison.Ordinal))
                .ToArray();

            Assert.That(unityReferences, Is.Empty);
        }
    }
}
