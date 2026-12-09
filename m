Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827636;
	b=fvsT4ou0ZKs1T1yX9tEbU/whS6HPYE1kUc4SS6AZR7FZVW/l9Ct+nb2N2YfUsZHGU4na
	 0ErBqIjw0JQDm0eWxcBQY68y3xAKuV+OvxzvvkWuqb9V+ie7VBMX4VjBwVjmCV4gz5/4O
	 GJMqtusQHbjCfc9wGdQrnPCiDogMonBBpAMUEpdhwLUKelmXH0nW8LgNAg8bQd5L8irc+
	 IeCaGFQz6Ah7pTkGY8IzdBGnLyNJu64LyV3SvPJ+WwXpz+d64VUnqVcy5MZtfsOQb09XH
	 0I7/++BNT7pUb/qKxguSg1tmRWFTQr/+4po9SJUOvxybEFqLfq6qRt9qDK+6tVZjyXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=OH8KaP4QRE4dJKGvhrHRhosrZvJMb9tBo7PVEvIi9v0=;
	b=ezXlbtdT56R3E3JrwrG4Y+6WdbRl7fh/9340N3rSx7wsjG8B0TV/FFRRZHZI5EqPB45r
	 kA+0bNesKKCIh+KB/EPqgz/AqYvxgwvwa9Xe2FztvGlDcafAerN0jHseP5w+pTB1oVqE3
	 jpZsqfuPRpO7EqAbxT2X978gGn2dmYB7dvMqu/yUsZyk4cTGzUyOTe/zBZ64rwFSKw2Ea
	 JBSH/nt4zWAKVbR7lupsEp6XwLSXpex6qlJ3AJSYhGnZRH2Oiu2PJDtxvLoPVd58m4HQz
	 50T5a94eh2p2cac8ZD7E8d5AQ9PEUCsuebvGU9WaP53no2whFXVs66w+GBa5cS+63hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XMLlYV0U;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32A56606A330
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 14:47:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32A56606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XMLlYV0U
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-949657a20d7so76685585a.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 06:47:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827635; x=1797432435; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OH8KaP4QRE4dJKGvhrHRhosrZvJMb9tBo7PVEvIi9v0=;
        b=XMLlYV0Uimx0elu4dZaKLqMmLRpK6JK3V57MatyfjpwUJiroBfCHE7nC5xnEx8E2K5
         wZB8gnLvbjReE54YXeLRhyDuoeHkKxWyI5bqVccoP9VCe+Tm9hrWfclOz6khcHYcHZ5M
         c38ZRvZL5YTyYwC39bhS1xHBg3a/HZwcri1I43KeX+ZI5BFqKiSHx8VQHEaUK3wsEf/h
         orHCA6YSTitFiXsHyUeZunRybgDVEyJKB+TAFPBr9aYpFWO0LKRpu1Ol41J8xXOQyIgj
         ev7F7DNoNesNeJwhVIu28N0uhYRtaOrQL65vPE1EBLNePj+0lEqbCm47rSVBzEtgOu9S
         fQ6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827635; x=1797432435;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OH8KaP4QRE4dJKGvhrHRhosrZvJMb9tBo7PVEvIi9v0=;
        b=kcWf7yZaF/grAemLPOEPAMsudl2kzEbAKie8qdv1fTW6DzrsSEtVOWXQO9lxLQRqEH
         V6MoPHU2aA0S6dvv9yQvZkaMdmQ8UhULGbj7gZx9b1EBKjYjYbm+gza2uuRGPRKEdzEu
         zH2sxrWxjiQg/IRMDJ7StRKN/GIgyN6hYfpqVPlHK7DFyMed23eR1TIJCmFl8ZGBlTXk
         dbO0I1JlO81g+rNeKz8XH1s7tcdpr50qxOYeMlLAbkcREaPzpV5pJPZVqJwVTkzIwYmr
         9oXjLExMcQvmwR7O1yAMiLea21ZeCjB61iS0ylAtEownTi+v7+d12SktY5CbukTcSpfd
         LI/g==
X-Gm-Message-State: APuU4Z/zvEcM8fdcNetD9IgJTHOteHmGJuP53Ypnd6tmmOcG6XGtmq8J
	nnQtEvjcP6cmquzGAB/xfuV24khHl0Ohm7ME3labV33/1i77c/QNgLI6N/nyDQ==
X-Gm-Gg: AZFdTZd2j+8aBYslhga8EQ8b8l7Yaea2yRWuvgBOJF0ZoyGcyySB7v0TWS3YD1f0SaN
	yH008bfCXEcak3gs5uqOv85S9TlZQ91bezL8T0oxXaQCGYtb5fdKgu9xVPgLifMoBnxLUoGyuS9
	3U7dqPdLUItEXRlcWRy4CwPlMWeL2jJpqM7qA6NQH/3FQZ8s08nkRTdXw6k5Ww+z6x/bJYtGQUb
	qiHyK4NkMWza8ASBR+Te5wr8DWkA4w46g7DaMSLu7Iu5OPE5c+kqjZbeXJN60pWU1Lz3AfiJuyJ
	9u+1IUh3H/tdQuuJaveu+Dr7KP2rfcHo0r6FIJvm1z705/70+5c71H2NBHqKvuhbgI2uma1rTGy
	1k5WpjWz70NadaKinqoSgQwf7OGmFfCNKwCSwcPwhSFfZ47lBEJPE/xGLOHWBCUR/2qLTPB0+jx
	QILAuZe7lyUZ1/pIFUY++JX/csRwr7yTxmnmNeQRtRCapPlM1Wk3kgJOPr7ZMJHsyhKD3C7TniT
	uGdRu2LZ3uKIj6O7ViL+u45YFV71AZ/WVbMYHaujHYpww88z2Swh9NvTp2Bbsg=
X-Received: by 2002:a05:620a:4515:b0:949:70ec:7e76 with SMTP id af79cd13be357-94ac2ccbe4fmr518785785a.1.1796827635040;
        Wed, 09 Dec 2026 06:47:15 -0800 (PST)
Received: from [172.17.0.2] ([20.97.189.103])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac432af54sm194055485a.3.2026.12.09.06.47.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:47:14 -0800 (PST)
Message-ID: <6b1969f2.f3e70d7f.1b15f5.3d37@mx.google.com>
Date: Wed, 09 Dec 2026 06:47:14 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8741254816540221228=="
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
To: linux-bluetooth@vger.kernel.org, loic.poulain@oss.qualcomm.com
Subject: RE: Support for block device NVMEM providers
In-Reply-To: <20261209-block-as-nvmem-v16-1-da95d4f75e18@oss.qualcomm.com>
References: <20261209-block-as-nvmem-v16-1-da95d4f75e18@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8741254816540221228==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1237045/

---Test result---

Test Summary:
CheckPatch                    PASS      3.56 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       PASS      0.67 seconds
SubjectPrefix                 FAIL      0.26 seconds
BuildKernel                   PASS      28.66 seconds
CheckAllWarning               PASS      31.95 seconds
CheckSparse                   PASS      33.94 seconds
BuildKernel32                 PASS      27.94 seconds
CheckKernelLLVM               PASS      30.33 seconds
TestRunnerSetup               PASS      647.23 seconds
TestRunner_l2cap-tester       PASS      16.53 seconds
TestRunner_iso-tester         PASS      16.67 seconds
TestRunner_bnep-tester        PASS      3.09 seconds
TestRunner_mgmt-tester        PASS      87.57 seconds
TestRunner_rfcomm-tester      PASS      4.45 seconds
TestRunner_sco-tester         PASS      5.49 seconds
TestRunner_ioctl-tester       PASS      4.55 seconds
TestRunner_mesh-tester        PASS      4.40 seconds
TestRunner_smp-tester         PASS      4.28 seconds
TestRunner_userchan-tester    PASS      3.14 seconds
TestRunner_6lowpan-tester     PASS      4.37 seconds
IncrementalBuild              PASS      45.91 seconds

Details
##############################
Test: SubjectPrefix - FAIL
Desc: Check subject contains "Bluetooth" prefix
Output:
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject


https://github.com/bluez/bluetooth-next/pull/1325

---
Regards,
Linux Bluetooth


--===============8741254816540221228==--
