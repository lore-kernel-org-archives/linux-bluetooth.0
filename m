Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797103840;
	b=wY4QLP4FC61W6XmRPDCf76H49l8KSXxHkrdglOlykLX2732OJP4bwL2ncbJJPFiNuTk7
	 jZ4YRmDhzWjvQiImxRLjPTLC8BVJHWEhPFqGyB5I8EXQUZ4qnFtU4tm5PMGa7GD8MCq3j
	 Bmc8fmHJbGdgipYBUksL2oaDqxYC6lCWE0upPvrxTH/EyROsdZc7BUgmkMzCkz1CYhIpi
	 FZz75iqUQLDkSMtCJc0BWnDZB/jelb/sBL5A+p1+qENgIf5EsifoBgc79fdUV0x7QDuTO
	 i1pz106YrwS3+TRL5+IN9e0NZqaXJch3BOY4kTHURqNguH36vqRkZLjF4x0wbzMpcGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797103840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=ZAObWZc7t5gOz4Ncmzrh1j73jPQLgcPg+4WbmE0Azfs=;
	b=0/ikswMtD+ChOe71fjUj9nf7iKIDTLyZv/GnSX4c4DYZCCM9CkF95zunsCiH1Uj9coC7
	 70tDsIWEelX3woUvyDjE+yUmPsGnEhpck37xTzGq6f8avlsgXrPVdpVLcn0kzqHNKd243
	 UuvsHBbBzppyGWiG2WmuiD3apVVyrb3OetBcCL9p4d5mriPOrFI0NiM1fKLgADf9wArOJ
	 23QhTQph0e1JSiCxahr0NwBAHy9k4iOoJIIAAOFienY7ErSYVc2UD2mdBGwoaai09rSkK
	 pYqiGT/hnUYBZSUKu2BSkRS1LQVq+DavboOXtdG9+XYwE7XgqvIGwp4c3qrjJj7xCVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J5lICLpu;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36BDB606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 19:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36BDB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J5lICLpu
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so399097a91.0
        for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 11:30:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797103839; x=1797708639; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZAObWZc7t5gOz4Ncmzrh1j73jPQLgcPg+4WbmE0Azfs=;
        b=J5lICLpuD+qNA/jZSMuJTQXnf015b3WlrEIxJHzVLUhzJJrV8aiRnXiBpjhAg9Cv8p
         mv3W3uy5Zub/sBtetuq7g5CI4gJrbJD8a+WreduLfZFDkUy2xZu82wOWAqwdkqmO0aUt
         Dfaimg+vOczt6TuLAGq2dAv1lvXcTXA9jfJ+PlkabBiVTVNpNDnpEUC5fQBjClVGN1p6
         Q6j8ZQNuIEJ94+sXykunY66NCSa9ij98vouo45MM7utrgw/oH65nxmI7Dg8foi9voavj
         OaYkdCY4iyWFHaLrzUSOiH7VpTJm80pDn3mNOLoyj5OCAEcSHOtbi1xIGlKD4j4+isvk
         U+Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797103839; x=1797708639;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZAObWZc7t5gOz4Ncmzrh1j73jPQLgcPg+4WbmE0Azfs=;
        b=2KtDwJ/ZnNTnKCDcY8dKG8TACYyFd9wShF0Poww8/IugL08DhH4YWDJf1tFHtYxnpt
         U9VVBdgOvvCTutsNCq/PG5CgBhcuKsP+iR1bean1UEAqF+HiZgc5I53kYb2eA1ldUKNv
         ItEsGasq8D5bJJN2ZLdhzjEZuGUsxsCNyglQ1NNUCFdatzLy+hvpgeWdSH8nIBfoL1l7
         Q4kusN0mqj99dgQYfdR+cnUytiLYbfujT5HxwYmHlHh1eI6enore1m5gltFu2LhdQBVC
         t0oWYBcZ6zjerh0/tnpARL0n6ds9Lr9NjBqidpgw84Dr24CnDkljV1W/t9NM1iH4wY3/
         gOpg==
X-Gm-Message-State: AB4q+uFtwZmP1Rp+ir63xQQb5MqVhkITbBYWFpwid40SND4Qf3fvRXsm
	QqwP3DZ4otzrd9XLwK9/Tj0uj/tV15/7ImTd0eAtWCIv91OAxBEjJa6iIp5g5g==
X-Gm-Gg: AZFdTZdMUd/vaijE3nLtWxx1JKkYlDtEfZCJnL7AoExnTQDKWW8wuzpGRy//C5i8baQ
	cGSp66zraVWheYQhwIAFDXrDGZCPws5OdvwIYBEikQh06qnh4Z159bNlsY19J+c6KA4d6lF2y1U
	bqY4XOMBOdbVd7eSSX8y9LwnFEUyFQld33OqZGtZVO3RoHH92U84VgHdUqXHAeXA2qhxEdTRX0p
	SUCLmmMY02DRHxRosuMMWndhis2Fe7AaxPmeEv8XYR4f6AWUkwlfj8Ex5ldxH+1d+v4xhPeHhVK
	dXZJv8ujbGgL70Q9iJMsmcZovEFwt7vPP3blbEUgAThlsPbTXPHVuFg2H7tHABCIo56AQnccHnj
	cAvzKcIo6hCpjwXpuUDQUuuOTn8aehGyEH+VG+85CCFuqAvJTQCMvhefzNeTl+zBx1QUWgp6wDB
	rMAhxBdgbtT7bLel//vsI4yy4XimYuvL2R/FpFgLhL2mHve68tCvTvucbDPuaGT+swOsnjjUk80
	ZnOfrhPCaDDlCZ/2hXXjh9YPK0S6l8UHrxsFszwgO3iCBERYmIaBSItlMH5gdk3G1XiORTFxwc8
	e92BQhbIZXtFRy4opRbyercj3bqtquxj9DZzA3ft
X-Received: by 2002:a17:90b:5604:b0:3ab:884b:65a9 with SMTP id 98e67ed59e1d1-3b8ea001986mr1168532a91.25.1797103839523;
        Sat, 12 Dec 2026 11:30:39 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-126.us-west-2.compute.amazonaws.com. [3.42.157.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf487facsm9706523a91.5.2026.12.12.11.30.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 11:30:39 -0800 (PST)
Message-ID: <6b1da0df.cc3d7490.18a439.3995@mx.google.com>
Date: Sat, 12 Dec 2026 11:30:39 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1337981308601478927=="
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bluez.test.bot@gmail.com
To: linux-bluetooth@vger.kernel.org, viennaoffh@gmail.com
Subject: RE: Bluetooth: RFCOMM: close listeners before module unload
In-Reply-To: <179704749969.42176.17930503236124269804@gmail.com>
References: <179704749969.42176.17930503236124269804@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1337981308601478927==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1240658/

---Test result---

Test Summary:
CheckPatch                    PASS      0.36 seconds
VerifyFixes                   PASS      0.05 seconds
VerifySignedoff               PASS      0.04 seconds
GitLint                       PASS      0.15 seconds
SubjectPrefix                 PASS      0.04 seconds
BuildKernel                   PASS      20.06 seconds
CheckAllWarning               PASS      22.98 seconds
CheckSparse                   PASS      24.20 seconds
BuildKernel32                 PASS      20.16 seconds
CheckKernelLLVM               PASS      20.31 seconds
TestRunnerSetup               PASS      476.90 seconds
TestRunner_rfcomm-tester      PASS      5.74 seconds
IncrementalBuild              PASS      18.41 seconds



https://github.com/bluez/bluetooth-next/pull/1354

---
Regards,
Linux Bluetooth


--===============1337981308601478927==--
