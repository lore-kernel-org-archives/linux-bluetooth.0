Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205979;
	b=CMGshg4mTlkrqwAUIBgQD5Mbfte0J+n3u8tTupMQ3YQmBlCGZr8xfXjlaLvHxWEI5uY0
	 R/IMFcV/flhio8q7XwtwreV1CGdW36zqFlnSG8pnOcS2lnCGBacApyohe46BiPyE5M9ZM
	 UflRLLlh5LqVwIFL0hcB+aHGy/Qvald4Aahl3OapUGJUeYrcKsUB4PKu3hPMlmrWIzNqi
	 FxXvVzgoE7W2KtMPE2OV+Z3TruTTRGuG4EsMO9pLXEbe3/1LArQvRG7w/RIMqYmQLwYyW
	 1hK3x2J5cuTa7rsPsc1mPC/oP5u7evPg4Im0FMvnfQaRrOjQIglNgudlDNtefqmEd5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=IMPbgAC1R1O5sPuaRRVATuhbKd1Q9StNAbAQP3DgqAc=;
	b=FSg3AHRfGm510EouV6h3LCHpL2/HxmHuRUBw7kZK5HApYlNI5rJUm4H5oSL4ojpv6JAL
	 YgBlRZ3EeS1ttY6t0ZBojLcndKLtsOasxJzD0RpmR5KwkNUSv8YUN6Gqe7kkmE7aO/w2C
	 cNN6ZM8tRpjilxS8XT4QqBziDyzofvs+i33hN6k8j47I5WHYiNawZf4PRNvoWwk5j1djd
	 y1Mb/m2u3Njn8EtatqEjd3bHXc8oP6uGKNIL/nF/BZHKYhgZlHfZSIFIiX63uLq85YeSK
	 NaTNInUUWnxMeOowAthIFvVRfAdtlklwqna1+6WdoFlw5PGzKUt2CTT/5rMBOY0oh2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X6EVCRXL;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED83606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 10:06:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ED83606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X6EVCRXL
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-945e6d9ceeaso1092069585a.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 02:06:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796205978; x=1796810778; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IMPbgAC1R1O5sPuaRRVATuhbKd1Q9StNAbAQP3DgqAc=;
        b=X6EVCRXLrhczKzOKDwRnvyQzZ0FKmkN3eOhty1p58XtpGXIw8RUgMO0RmswABquJNZ
         aIoOTCwOYviSEBeENnpgM+iwtQas1R7Txr0Z1AIupEC0dwp+RWP51lad0z9rWyY6qo+b
         i4CdRvK0CKB803T6VW3YQqvRh8pc1k2/eB3ZEsz1ttBLd3wSwuZdULyW4t7zokGPjMCn
         Qr2Gp2CSq73io1y8UfXjFgkh4qgHX5uq1dWu8XVxvMXyXSh1+FNk2CwSPGDTeAHuy0zz
         VmRYgp/2S9AsU0m2mX4s9oGR2xRSKJ+iNuVVjGDk1LCYBVoyrtXYh/MkAQjlZOJQkuEs
         amcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205978; x=1796810778;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IMPbgAC1R1O5sPuaRRVATuhbKd1Q9StNAbAQP3DgqAc=;
        b=wPnRGgUfbUaNjIHUq9YKArHEIvXRYs1ovvlfoxjVH+5HM79ZPuiKgn3yhf4b4zICrH
         EojP4PjcDVUpWHDfXA+vAMTm878F/SrHZqi/vqsC3dC3jc/gMBvfAk9fAsPvqSa8n0Bb
         irh5MNse0vtVCKOQNb17abJHyAVNyeapgt7iLRLRNrcXAQPOcSO2Gmjg0Ag1fiWXGvuT
         O7x1Yo+mktbi0/UBEGeHNTpidVODfJq+xdDFlUSTpouzsYgzj/6j2Qy3C2ACqsCnDNf0
         NRjZoSkC95eZ7G8UA0BREWkrE1gjUApPalICZBk8KPV2po/aXAIoWA8MLJon5zL2/Eqz
         cacw==
X-Gm-Message-State: APuU4Z9Z7FSlIOaGosNIC+TUo94CwmlOxsZPA6xeDt93I9NEfvNg+dqC
	I0nZAaLqcTnBYW8Og99E9+Vi3LyeqPKJdUcQN5pIj5ljgPv3mV3h4krjck1odg==
X-Gm-Gg: AZFdTZcDTYAAGOH7v4bxKQWGWUYUrs+/zL7TMix4YvS5Drs1jdQFK+FW+29pWdswPe8
	opRZGHHSQLNS0vxfxmapQZO/q7bAuOJ7hHILbv69F6NZ6lrd96Z6KWKnA2rcjMOBWI/Ik7oVq5a
	Fu8qnZURhQUnE8st01Ut7d65sQk4sXPIKYcEmUJC5gbkoxuUK65xjs55vd3p6Ud7hfhK6IlczUn
	FcdEaPi4kKF2mR4bW9fq1yyI597D1tgclxji9ZS1D3SgvvUP03aYyqu8mlfr8I3ZFsXVrmqLUle
	0MiiSX7cwtk1cb1A5tbdnFt1B6ghMhH+W3pGqcr/BgBtDF0N+rNZ6s7dxB2sD7YCZTVP33p/ebk
	O4Kw+Eq5HEDHAmE15jgEgio1iMLf1ospfSK/1eHUBUV9i8Z0mpBUxNrnIanf4yVRz//V8rJBgoM
	YL4kjDsO3woJac7kRy3QU8JT/RfIw1upybfIUOGSKC1nkwArsv3iIWs/QEGhx5r/4ZhfKKGlrXX
	pjtXz/RxKkF59KhyBxKdCkhrEjD9KbwU1X/Larl9xgFHeNvk50tAzx/ibNSE9k=
X-Received: by 2002:a05:620a:1b81:b0:93e:746e:235c with SMTP id af79cd13be357-949ba965a6cmr7061092785a.15.1796205977975;
        Wed, 02 Dec 2026 02:06:17 -0800 (PST)
Received: from [172.17.0.2] ([20.81.246.237])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9217efd0637sm191112546d6.42.2026.12.02.02.06.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:06:17 -0800 (PST)
Message-ID: <6b0fed99.1800fd7e.25977e.8e76@mx.google.com>
Date: Wed, 02 Dec 2026 02:06:17 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5590724862475418517=="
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
Subject: RE: l2test: Several ECFC channels and sends on demand
In-Reply-To: <20261201195206.3563930-2-simon.mikuda@streamunlimited.com>
References: <20261201195206.3563930-2-simon.mikuda@streamunlimited.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5590724862475418517==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1228584/

---Test result---

Test Summary:
CheckPatch                    PASS      1.41 seconds
GitLint                       PASS      0.96 seconds
BuildEll                      PASS      16.93 seconds
BluezMake                     PASS      232.94 seconds
CheckSmatch                   PASS      239.19 seconds
bluezmakeextell               PASS      77.83 seconds
TestFunctional                PASS      1013.45 seconds
IncrementalBuild              PASS      241.57 seconds
ScanBuild                     PASS      859.33 seconds



https://github.com/bluez/bluez/pull/2954

---
Regards,
Linux Bluetooth


--===============5590724862475418517==--
