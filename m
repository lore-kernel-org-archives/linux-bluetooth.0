Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436469;
	b=bn0s12nM5E3XsGhrNkNcjxR/8ltrhm0/qz52M7I1wIh5yvCwm63PdTxATCImIJhmyRqB
	 I0EMBROU6i0yDGe4ZECAkTDjGKkE4LsuVy0v8hksfsmZUY0pLMpkWClFiWL4a+gEccxNY
	 ygXOJGrxTd9Vdo7hpkgVIQCNknul43deUZZFk1FaJAjDdj3zRnnXwVdZl/C2uM0f4rLrz
	 ero33vbYZJrK6mWURLGP5PzsLiZvHUyy9pOUcMwIL91rlxtV9pyyLXTOsXOn7EBzFX3Pq
	 NxXFw35O78O9QgYmB1KRSzZjCAV8cxBUhz4QPh/xdAjU1Dv4MbFKZabLjOLMf8atg2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uBSu3rtOV8nU4AMPuQHwx0C3UEmmVnl6Id+PmeYLqOw=;
	b=x9G2LHLVsdAcIe/r9c/0MhRnORoUe2712Y0yzcI5CH7jUfgba5fP0fz/zMT5kKQVehSg
	 UFRvxv7eEJ557rF2WbGheMD+gqQ/rdzXceHzEi4nZc90eRR/mly98GymCvDP0oZfTMDd7
	 V39qc7o34J1BeObEmuYvW2+Nk9J4EGzew4f5WTp64UhGnShWy6DELJhSKAfe4gDGb5NB6
	 E6ABNya0BoAq6sTA48QFJ9qA/DsuFiD2e4Y0zBZ3T3APfVTL5fl4Sqbt8yvSoiOB6WTr9
	 12M72RWko5E+YnWd4RploOxIbMYMKJW+mHEI8OXzniCej2/fHpvSDsZyNmTLdalxbLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X51XUhmj;
	arc=none smtp.remote-ip=209.85.217.42
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com [209.85.217.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05789606A32D
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05789606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X51XUhmj
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7db06eacdd2so744311137.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 07:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436468; x=1798041268; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uBSu3rtOV8nU4AMPuQHwx0C3UEmmVnl6Id+PmeYLqOw=;
        b=X51XUhmjAtVdvFQw+omcBItYmmQshGyjbtJIHPjYI/6q0tU94dEYojWcZMs6F1t9dd
         Z5ZB3lQoANYG4GmE8IoQ8lzg27DSoZnmEo7k5SnFE/Hprm2gp74vhy/SmCkJ7Xithqd+
         bHCLPvqB4oDL8ljLezxShkBATgByqdTm/dIJ000PfX4QZ/INtmUESmC1TfsRne+y+m8R
         iDAWl+2oVxgaksVOF4shQpF4irbmBgFAeUTdyxkAHeXJKBgobSWOR7j9Rf6RAvKQdbH9
         fVhcRcrPL0jLdMzuNojvp9jIh1hGvrGRGYbAvUIcEaQbWnBAvChWMzqtAQyRlP8iDeCu
         l85w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436468; x=1798041268;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=uBSu3rtOV8nU4AMPuQHwx0C3UEmmVnl6Id+PmeYLqOw=;
        b=p+wCvI1DNCqcNM6J0Rxz2+jrhrinyCtTvFDKOhfCS0QCBmhHStv9+FAqJzzOomU8kT
         Z7MGIAp/FaDZ8pEq2RQoNTBBq0f9ayt6EhnkFNmQgbs2CY7mgLYEb3gf8NWinIH5+NEc
         uDXHPHL43XO8H5/vjASTgHgPrCDWBXZRTJxXKjZgud0tU84PwsR7jNix90vLRq8JIiFa
         O8NUur5aas7nThborYAH+ThctLvYX827xNmF9RfKz2/oR/ekB/HdbbU2eZbEQKkfQSqL
         /pZu1o6TL1AzNeXEG5aFYUPB5RXfmvX8kYi6YfJgKOC724mrgQ7D5vmnuHd6rCE0hwyN
         Whmg==
X-Gm-Message-State: AB4q+uFRCqxMji4eNXTX5xUJu7+nPciQxNs3wUw82trswsQc1flFqGGg
	TYcwzJFaGxVdA1vvHjA5s7ByLAb+gOz78zWsqkoB/CcCSBRMGDSsKSWTHGG3+lS2
X-Gm-Gg: AZFdTZeSnuV2w1ZTbP2KHzDIoofNUegKHHft8pY5uHzC8pPaVqWHpU++GFS/lAmsxyC
	GdB+NakCmcKRLPW7GFzcvmhSYB7vDddEw/n++0Jg8h8c8L8tSh4pjy6I+LnwsGpMC9KPnPpsFoU
	kKC0If+r6C74CocxB5/wGQ+5a+2z0PZczOlEpvKnqrYBkI+mS2RqI/9AG9Y6EZUXocbNIjizQGz
	BH242YxcG7NriH1ElJSc1QvfKGaygVU93lNeaz3XNK6iAOZ4Fv4cJ0b5lUUw28LIrvRbWkLF+Hq
	KnWaYE2bGbzeTUIxZily3M4q7NGONc8WyFuqwb0no9qrZkp7nt9H8r6qsAxPGPPag6ggcMLnflg
	4hw8R5qrjIzrNMfrhRg+tLpyZ6aZ8idRjPqhqIh/YDwtubX7udDByghxgqv1KTKq311LHeOcZDd
	bHulVE5dVHAw/HMBszkKT3EEitQwCFyD559OQAzCjcjfglGh91tqQgPqTGZVJZPh+InTKhyfv3Y
	z/TF6Rebfi5p8+ourCbMep+6Uh5Mhz1aDWGJNtGIE+n39EDN9JVUXbfR84EXCdYYQDAaoUK1m2A
	feBTP8wPBAs1OVfb3gvGFZLIOfmjx/SFcqny14xUl9AYoGYi0Jx8ccw9mlLzV6efLsow+8nqi/U
	eK3nE9bPVSrCaj7t80NZBtrPtntrm4iu6vEQu8IBFkFRkXOKDzJ2mnfR/HCVMsFBczQHbnvInKQ
	uXORV+CzkN3wN9I8jLHH8EQw==
X-Received: by 2002:a05:6102:14a8:b0:7b4:bdf5:9307 with SMTP id ada2fe7eead31-7dbd048c193mr1417480137.30.1797436467859;
        Wed, 16 Dec 2026 07:54:27 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc0790f56sm1768399137.5.2026.12.16.07.54.27
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:54:27 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 05/15] test: functional: Ignore stale SMONO transport removals
Date: Wed, 16 Dec 2026 10:54:03 -0500
Message-ID: <20261216155413.91596-6-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216155413.91596-1-luiz.dentz@gmail.com>
References: <20261216155413.91596-1-luiz.dentz@gmail.com>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

After a power cycle, a buffered removal can be mistaken for a new
transport. Match only the paths printed by SetConfiguration so the
QoS checks use the reconnected streams.

Fixes: cb16c5692958 ("test: functional: add SMONO and broadcast AC 13/14 tests")
Assisted-by: OpenCode:gpt-6.3-astra
---
 test/functional/test_bap.py | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/test/functional/test_bap.py b/test/functional/test_bap.py
index 158a9fd97ccf..f3bf1e7f3a17 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -1843,10 +1843,11 @@ def acquire_all(initiator, transports, cis):
 
 
 def acceptor_transports(ctl, count):
-    """The first count transports reported by an acceptor."""
+    """Only match SetConfiguration, not removals from a previous link."""
     paths = []
     while len(paths) < count:
-        path = expect_all(ctl, [TRANSPORT_RE])[0][0].decode("utf-8")
+        match = expect_all(ctl, [CONFIGURED + TRANSPORT_RE])[0]
+        path = match[0].decode("utf-8")
         if path not in paths:
             paths.append(path)
 
-- 
2.56.1

