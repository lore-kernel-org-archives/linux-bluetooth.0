Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324445;
	b=X0Ci98r5sSYJoRMbwR/ptKsjlFmkHJjBewCpuLsjJfwwtfInejZ+eujQWyQst+QlhXu6
	 OmGIlJq9DMx8SttImTAtJX9YLIEnb91idJjoTqjuNsTBoNXOPwoV3aGQQEdgY8YKprVqz
	 zQchQrAb4Ycbd1U7F5jA4IOSs/g9PDHlN6AuJbg3/az0SZEgLHVdiXygC+D+FLgQcCWZo
	 FYEINfUJCLkQ1uwiMLRl0D4r1efQ0hUWtYut72M0y5GOKFbBeaTF09GF7kfsUdTULixnM
	 zgWDFXB7z59iPNHyS7cl0GIsFhHkrTpViHBCubMmVEEJQLOzknzxm9eoMrx7MnLtP9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=xW+CNt84uYQ/uDebM5FDRMDZPYUjAyHOcWVndCXwiwM=;
	b=ijJ367+jyiqRcpBxjX5eGP3g3fY65eLiIxIB3BBEdCwSnp5m8m6ELmVJusaSySsK+5Xc
	 7xTX2+dXuvl4EQLOPBqO8WpuobAf9J2gHDePmekCbMYaYSwiIjlex8LbF1kRbhxqsysSn
	 SuYimKy3qqi1uHZ4th1PnOiUwe/rTDaZvuWyD/0T1KtuMbenhrsnXqrpEIAgEkwSVJQoU
	 uEe5VIpdQk7szCPMB4gv+i+1K/gXzpzYEBqEw+4OwkvB0A+U/jTlDLGM0KofBli7cHWI+
	 TST4Z8D/aK2aPp9HiNVl9HuAV6c0I+hnav4pMIeqioTQudWBOOkCalkpfrL2Ems41Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="udEls/CV";
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78DC0606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 08:47:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78DC0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=udEls/CV
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2efe591a1f6so2148345ad.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 00:47:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324445; x=1797929245; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xW+CNt84uYQ/uDebM5FDRMDZPYUjAyHOcWVndCXwiwM=;
        b=udEls/CVNzTLGqBQeHHgm0mv76PMry9nouV3w7+DLHPkI9OMg5s8zHOx1TAa+TJPxT
         8QH5NiRxSBv1jdPC9VJhDbwjwTxESOkUPy+4VCf9gmz/BYF+dBJBVvpeigBaI/jFNFh2
         63Ue1hCF/VoDc2wqiMGmRdzBIR+YdxZ5oaOEDEJptl6zw5Ox/bWNseuQwxpTE2BsGK6i
         Oc0/jsV1mn9iEUYUzMbVv0q/j4EFdGzQGg1aOeotrUCnibOQDJHzwH4lhZg+THokOi6v
         hIS95/fblztg3aCLUNA7X+Vp/CWTFM0QeWcH0pq0bmV01vQ+JPdDlSe1+kOZ/co5Z51h
         x+jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324445; x=1797929245;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xW+CNt84uYQ/uDebM5FDRMDZPYUjAyHOcWVndCXwiwM=;
        b=unORUmWFeWycNqldgnQSoK0vYoTw2HUlBBv/i368q+rSzBxiMeMAt4KnCXtCAw3Axq
         BER/OsIz4zaNzPJgcUhkyYvouxfD58X8XdJ/QntdEzYiMxa8VKSIhnEr+6UfOOw616UZ
         IoAxqQWgp4fgOMWoKFVxan3Q7CGV2xMULcQl5HP5Wkif7scesijTMo1sGSjvw0BTblwp
         IsGyBWxUJfaW9CqLuEMFiUEfm30aAFIuC0oc7NBD0QqLJ1OZQ0z1t5R/nCVwHU1EtaVf
         3b1WczrbVMz8NTA/lxMhZycRSngU+sAliD9noimGGxgsAusHHvKAJwaIcBK4AuZkhlc3
         rdsA==
X-Gm-Message-State: AB4q+uEkNEROwnuO/bJpLVRPcJfgPc4f5AGR6zQXjLvwDwvYB5Jcr+BG
	4ZvIrWJqW3ejtWmfLNNsaF7Wu7NCOytV0vzX5OxX9kW2XZ+LSQ3P3GZimnVItQ==
X-Gm-Gg: AZFdTZdunYhC7qnD9WyrqiY2RRBmnx40p+QRfwUEgUJS8Fv98ehEjqCSD9NtMrMtzM/
	bzWsD4Q4X1+mwEs1mPhRz3fT6VPnqCI3PbADiTPaS5/wiUlSO4nySLwCpbGQvVmCoiec6vnhPio
	ErdvyROU4Q0FCdgB15rAP1DteywUctip32U6D9YSic8mJn6K0J5gQFvUaeYOjID2WnXRKsJ+dIw
	nQeZ0v8APNDik+RyECSfrVk+8LozzvNAHBQZXxPOwSNljqm6RB18FFntebNBqy5WDaiOzPm+QFy
	RlinhKHIqY1vXdaD5czb/J6Y0CStZq0UchE9bP7vPH/HkevgOQpctndn8ApQnIM7sF0IdBFqABJ
	ZfMUx4g2N56zGttFcybOOSv6TdC3eTqGRD4hAZ6lvyyHZjUJg2r7ya4QDKAc1keMredRw/foN2T
	RTueGwC4qfdRnAEPhutJn2fP1+Wgf51xec3gzxiu7ClvllNVjkPcblgMpNVZYMR2iQhFvVsDRNV
	sPU5zt4B3hYqqaxUYL5P/4Hv37vbMOrR9WpIVxY5BDYCLuwUk8PGC7jWfI=
X-Received: by 2002:a17:903:37cc:b0:2ef:fcd8:df75 with SMTP id d9443c01a7336-2f4a92cf805mr68044745ad.36.1797324444681;
        Tue, 15 Dec 2026 00:47:24 -0800 (PST)
Received: from [172.17.0.2] ([4.154.40.9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28d8dsm12273975ad.21.2026.12.15.00.47.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:47:24 -0800 (PST)
Message-ID: <6b20fe9c.3951536d.1a458.bc12@mx.google.com>
Date: Tue, 15 Dec 2026 00:47:24 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7109016586743678594=="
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
To: linux-bluetooth@vger.kernel.org, mo@mowerk.net
Subject: RE: [v2] Bluetooth: hci_qca: WCN3950: Drop baudrate change vendor event
In-Reply-To: <20261214170334.2009473-1-mo@mowerk.net>
References: <20261214170334.2009473-1-mo@mowerk.net>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7109016586743678594==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1243229/

---Test result---

Test Summary:
CheckPatch                    PASS      0.57 seconds
VerifyFixes                   PASS      0.06 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       FAIL      0.21 seconds
SubjectPrefix                 PASS      0.05 seconds
BuildKernel                   PASS      32.70 seconds
CheckAllWarning               PASS      37.96 seconds
CheckSparse                   PASS      39.98 seconds
BuildKernel32                 PASS      33.10 seconds
CheckKernelLLVM               PASS      33.96 seconds
TestRunnerSetup               PASS      757.52 seconds
IncrementalBuild              PASS      28.35 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[v2] Bluetooth: hci_qca: WCN3950: Drop baudrate change vendor event

14: B1 Line exceeds max length (81>80): "Tested-by: Majid Hajiheidari <majidhhdri@gmail.com> # sm6125-xiaomi-laurel-sprout"
25: B2 Line has trailing whitespace: "    "
31: B2 Line has trailing whitespace: "    "


https://github.com/bluez/bluetooth-next/pull/1372

---
Regards,
Linux Bluetooth


--===============7109016586743678594==--
