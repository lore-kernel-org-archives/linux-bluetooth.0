Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979529;
	b=KifXl60k2i8++mhGeAvSYpQma+pQr6LWAiHrviW1QEjjv6aWZ7ZsoHc4z0ozCqrwll+u
	 9lUunlbZb9J0J0lyBTs3HJ004EBaaUApBopUz8lYbSz8qO1oqBM+8VhOVEyOQO/syKRWO
	 Ej3UYgEHOx4mVIkiTBRwwwWeumkI/L1+kLk25hvwS9BnjZx6cmuZtAd4tIxL6INTgidGt
	 9ebV42pqi2XkGcwt6EbDLTzjLfPGA+7BFGT88ZsQk3L6Zvd0FpvRZMVnSWE7KTEPrdAW8
	 DEl9rOhhSonkQMMkzpUQXiAY9OOpJ0LME7aQWebBHiQW386UPhuaS9fQb975cVz1mhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979529;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-GND-Sasl:X-GND-State:
	 X-GND-Score:X-GND-Cause;
	bh=bSRUsZ53Wc0yagygG0H5/bUoJ7YSG2kAVvEj7bMOjm0=;
	b=v7LHS/wGQZeNiKnW1FdnRQnP1+qKQfsSfCzFj4P8+CX0EXxYIJt35iV8kw0gHya4owcy
	 XGDuBkFANgrv+10IjyFbYFufRakEgfF+RTP7T2jNtf5R9+lPUmSwmmThpKnvJrxfKpbyi
	 5co56gzdFi1D99jYTeubMlqBLY82sqfaCqYz7QN5r0jGtR7WLX9sVmQ0D+qtber+b6Ibi
	 /kT5hbqVlp3om0d+ncSb3aXL6Perriyn/Uv3GQruNjTFAlXbj9bCe5xuQY1pvB2W9X0iN
	 Gqn17XPcBG2wNPwrQG61ArTm9MzrAeAsrhyAxpsYY8715dYi6JjJl0VWG17u1PxDuPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hadess.net;
	spf=pass smtp.mailfrom=hadess.net;
	arc=none smtp.remote-ip=217.70.183.197
Received: from relay5-d.mail.gandi.net (relay5-d.mail.gandi.net [217.70.183.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A10BD606A682
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:58:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A10BD606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hadess.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hadess.net
Received: by mail.gandi.net (Postfix) with ESMTPSA id 86DA042B21;
	Fri, 11 Dec 2026 08:58:39 +0000 (UTC)
From: Bastien Nocera <hadess@hadess.net>
To: linux-bluetooth@vger.kernel.org
Cc: mbenatto@redhat.com
Subject: [BlueZ] SECURITY: Update security policy for recent changes
Date: Fri, 11 Dec 2026 09:58:21 +0100
Message-ID: <20261211085830.38120-1-hadess@hadess.net>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-GND-Sasl: hadess@hadess.net
X-GND-State: clean
X-GND-Score: 0
X-GND-Cause: dmFkZTFLx3p0LlvtCJd4G4Nidcb7pXYOXhvjFFaqBeq9T/mbYlxn6xSXRynN2bVSC3bqV7HY+jySucoNmx4JwuDI1pen6kpImq0IYAS8Gc0swAwdXkd5VE6Ptn3E/okCS7K3eQBAcLCZGh0uDjtVWUf+jQUJuhQiKrd+MIS5eKBqtNuLxTRnMvmfcsknA1VyQwms0Gdg5HLL2Md44V5PEfeUacHgMxaYdyKLMjn5V4KYyT92ibku0mv4tQNa5NQpqVFj70bIQkILXGL3fb7lCRseA6s1c+eyze+hjw9kQzXqSK5NpVtKyozrFeiJe/bxhMaktXRnSiLz3yMQgSLK66L9TUgNXxSCh1dYxJQGfaDP+xoZpd3zDHwRK+atsksKoKucjh++8zfv37cyRMl0EuIGgPKW4QSH8GWJ4W1iDngI6Ia0baZLU9MDTU9LOy0/tvkMW0i7vcnYj4J6pXKawuWUFXNu8FqSv2NB0FTSDgxdYnIBMRW8aeXOiQoFPha5xnYrREPyi+YTE65MRUC4GM49yeKhupgtt1Yd9knbR8l2MAs5SnqWZ1+C5okwJNWJSC6/DRhroIRk6H8iPyJUhphY8Q/q4JMxVlNNRRHbpNpdibnQTzpuse9KIL4gD72oPiLbbZvyNzcJ8k8aFys5ykUrE+qL4QNBWwNzF/DJqfLI5YVfPg

bluez will now exclusively use a single CNA, prior to advisories
being published so that:
- CVE ID can be used to identify security issues immediately after their
  public disclosure, with no gap
- the CNA can be responsible for disclosing issues to third-party
  distributions, freeing BlueZ developers of that work.

We do not document who the CNA is to avoid researchers or outside
parties requesting CVE IDs on bluez' behalf.

The name and contact for the CNA will be documented in bluez' internal
security policy documents.
---
 SECURITY.md | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/SECURITY.md b/SECURITY.md
index 1df0fe2c1b82..26d1f65f27f8 100644
--- a/SECURITY.md
+++ b/SECURITY.md
@@ -57,10 +57,8 @@ All the vulnerabilities reported through GitHub's security advisories feature
 will be assigned a unique GHSA, which can be used to reference the issue
 externally.
 
-BlueZ maintainers will aim to work with either
-[GitHub](https://docs.github.com/en/code-security/concepts/vulnerability-reporting-and-management/repository-security-advisories#cve-identification-numbers)
-or [Red Hat](https://access.redhat.com/articles/red_hat_cve_program) as CNAs
-to get CVE IDs assigned, on a best effort basis.
+BlueZ maintainers will aim to work with their preferred reputable CNA to get
+CVE IDs assigned, on a best effort basis.
 
 Vulnerabilities reported publicly through the linux-bluetooth mailing-list,
 or in any other manner, will not be assigned CVE IDs, and BlueZ maintainers
@@ -69,15 +67,10 @@ will not be working with CNA to get a CVE ID assigned to that vulnerability.
 ## Disclosure
 
 Once an issue has been discussed privately, accepted as a security issue by
-BlueZ developers, a fix created, and if the severity of the issue is
-high enough (usually only for critical/high), BlueZ developers will aim
-to have distributions forewarned about the issue through the private
-[linux-distros@vs.openwall.org](mailto:linux-distros@vs.openwall.org) mailing-list.
-
-Note that we recommend informing BlueZ developers and working on a fix first,
-before involving the `linux-distros`, as this list has a relatively short
-embargo period which might not allow for much time for the BlueZ developers
-to create and test robust fixes.
+BlueZ developers, BlueZ developers will request a CVE ID from their preferred
+reputable CNA that has agreed to coordinate disclosure to
+other distributions through the private [linux-distros@vs.openwall.org](mailto:linux-distros@vs.openwall.org)
+mailing-list, which project maintainers do not usually have access to.
 
 We will not be doing any coordinated or restricted disclosure for issues that
 are considered of low or moderate severity. The advisory for such an issue
-- 
2.56.1

