Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936351;
	b=kCchF3U1Fah0mVmHuvixjJ7vO5RXloIb4pfQRwFoMfUGGeecZ8QFsYRDD+uzGluF8kEt
	 p4TWUPX261kdixSHMi22pWx4lxT+9IZ7+z83bwJX6FXDdM0LQYLp2LB+i0OwTwXBcUiQt
	 WAXXHHLbau4cv0l+lJnsFxdaCaEjLNkXiTo1Q9VNCRBP8BqWObhk2GhjjFPN+23VcgNVj
	 nOhRrsS6TGXGA52uSv56NqtbnmyLCGGDfP9/ret2IfjpLAaPg6jqNuYtjOqpD7tIXC8Y3
	 w50cv4VefhkfbkH6IPdsc5b/oc1telZvuK2JTrzoj7jyp39R5DzlwLR1GNz2J00+Oow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=HVNe3jY/oDe6RGWe6EsWwLoIiYtoXr4VsQ6tdHn0RwA=;
	b=vU4QJM8vciu8CIxQFgaWLEbiM12LYQVKypQxQ0gUo08gCqiSrhbBo+4JD5CsAzz4xoH2
	 zxRjooMyH/CFS7YyE6Nxpswf3EzgtV1h9IHWgwx2rakUhouiUmPsEea8WpYPh8urQK9BZ
	 JjBbtI2ICeGhR+6mlTWJK7BUW1FKYUkfrIuS1JNEdYMYiWHNF+NyjKqOUpFtXrAZGlrAR
	 LrgusTeZxxa6G/GSidtxgEp+2Jd6YkCVHcyWq7tvdZ7SmPamVriWdueie+nEAlicCjYcG
	 s67c778ppQLtFB7SJwPOprZL9ywtGYhzsMmWqlFewHcaL96ulUyDWbGD+M73coAQrag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W8NQfttZ;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A7E606A329
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 20:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5A7E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W8NQfttZ
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-49429181ce9so21783fac.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 12:59:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796936349; x=1797541149; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HVNe3jY/oDe6RGWe6EsWwLoIiYtoXr4VsQ6tdHn0RwA=;
        b=W8NQfttZmxJzCWlP/oxbaWffZmTD6ib83EBTh4LPrIAQQuZUvD7ZkAtzNG1FlN5KZy
         L+v0WJ8AYwqiHSsgVv1f4HvYs9aIEIll4y75tlouw6RkvZh2ZURv7cXyQwWD2exClOW+
         MOhUTm/eDa8cyxwXh6lntxjno+jmTvCMcMrfs8h3Dbsl6aiZeL5qDvYm5QF02GOm0+Se
         6AgOhPrPXgfYl7iOX7CBN5BTixE0ObNGF3a97ldRiszqYhAZ1ZHSrOpCxXi6qwSzz1Ra
         o8FZ2lV8JNzA3uuzRyxN4WIwwHLAVLQ1v2HrydzNqrK+ni73S6iH4t1ozBaTIeP/LFFw
         a4XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936349; x=1797541149;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HVNe3jY/oDe6RGWe6EsWwLoIiYtoXr4VsQ6tdHn0RwA=;
        b=gV2qzJ/p/+bNN9EO0dZnL7Ca6r5QWK/+AD7UvnMFqOMUEBCfYPj19K9CMswq3lq3KT
         kQjwAWa3zQ3vQhIv57+Wxpr47By6wIpckZY1yGqIvSeTCTsRSFIgQ4QW9ZH+ldAhq+xq
         hBsRnFUEdjcGLbLy74VsNgCfh4XjcwgvNzVtDA2BbZGFqK/TLCfW+wxFx6Fo1BLQTU1b
         twj5hWALzizKNNC/qfB0VYUsUAk7nkI6Dvf0+BqVOphgNVbZ5558uIG9MQo87cjBPFuT
         WS6FRNTMdbVnfq1OUmsRgrezpCrR2jVrKzuhmc6svTXhuPOH36N1VlMQTQYubLD+N8P9
         hLhA==
X-Gm-Message-State: AB4q+uFAydRJLg59ylFYICMb2YKS2Ljq69ZH0H27UjPHwmazo0GEekF8
	RMvPiuspTcoeW8zt3i5JyR1azYrQ0bYUMqZMdXRnUf5hC77WesrzfZIJmMxHpA==
X-Gm-Gg: AZFdTZdL3/0E2stMrw4ywlVBW2gXdk9sSiCEqcaSBrUtqALqStFrT7P2o1XkCOUfNXn
	G1ISsxbom0tNfAwLVW5fRSCkJRykSXFYpj+KzOqwGXXrrtuP6117W64mlAVVvuJD9GMvtDInuRx
	LcyuGJpvVQAxM/NcsynsbjGHryAAxdOfvIdu7XbMH7SVJHyyP36BSAmosTYGeN78MsIFaklp14X
	cShpr23BZEcQgk0DgG7S1zOgce7wfBnZl3h0nRnmeC4t6IsPtmOwQ4kY/+IxqC2tbLw8N+6ZscG
	1NyL+BHdFCuTSp5fWQo03VShZ2t5iSjrE9D5PHWY35qKtb/vmTH6rJoWyIU2SFS+R/BfIm3pskC
	RaF/VwzeJJbiAA7Ux+ZrOL0hzOv33aIF2E64m1Mf+bwtpsDij66+/A8pyjLeZqOHeA3pfQztSKF
	kPf5QVLfOKFmGMbfE2ONFY5ZKREvP/cC1X4YdeVU0bceVIzD9RXKj69SCNRJY68X0VX+viaRmMh
	aAfTmMrMKJmRw7rTNEKIdD21Do4rmMQSsbHWr/+/6fyySKyv8Qzyrc1+53qkTuu
X-Received: by 2002:a05:6870:f621:b0:4bc:9772:7c9c with SMTP id 586e51a60fabf-4fac573d41dmr315083fac.49.1796936348751;
        Thu, 10 Dec 2026 12:59:08 -0800 (PST)
Received: from [172.17.0.2] ([74.249.133.168])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm190454fac.0.2026.12.10.12.59.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:59:08 -0800 (PST)
Message-ID: <6b1b129c.36cccf01.2f3212.8afa@mx.google.com>
Date: Thu, 10 Dec 2026 12:59:08 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1149975275104691419=="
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
To: linux-bluetooth@vger.kernel.org, simon.mikuda@streamunlimited.com
Subject: RE: [RESEND] Bluetooth: SMP: Pair without bonding when not bondable
In-Reply-To: <20261210114038.698339-1-simon.mikuda@streamunlimited.com>
References: <20261210114038.698339-1-simon.mikuda@streamunlimited.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1149975275104691419==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1238217/

---Test result---

Test Summary:
CheckPatch                    PASS      0.51 seconds
VerifyFixes                   PASS      0.09 seconds
VerifySignedoff               PASS      0.10 seconds
GitLint                       PASS      0.24 seconds
SubjectPrefix                 PASS      0.09 seconds
BuildKernel                   PASS      18.85 seconds
CheckAllWarning               PASS      22.25 seconds
CheckSparse                   PASS      24.78 seconds
BuildKernel32                 PASS      19.63 seconds
CheckKernelLLVM               PASS      20.49 seconds
TestRunnerSetup               PASS      453.27 seconds
TestRunner_smp-tester         PASS      6.67 seconds
IncrementalBuild              PASS      18.80 seconds



https://github.com/bluez/bluetooth-next/pull/1335

---
Regards,
Linux Bluetooth


--===============1149975275104691419==--
