Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056693;
	b=L7GCXBKuJ8tkOvGpB3h5foNxvGGzX3iLk1U8CxKMvl2RIpvpDxYupBAHQBpFSn3R/sc3
	 /Jy3fMoWW+zCjMbsP0LmGn9SgOfHrYjveMbg99kX3BQjr4EEcYuNS8PpmdYRPbQMaSSzk
	 yceC5YdUORWo7n9Y36D3jDafFQT8k7tmGzSPpKRwOZvvwAgPJAxZKGOeMH48cReOI8TEg
	 DBFZdTdnRRYKBVi8z5eowqBL8j4EI5+glerQCPkJyVI4pHsVbEDO4a1XmeIMOHK3RbU2E
	 b1JTRYQUeZP2wX2gha/Mhrbd4+s/msQPXrpgt3E26q4drgxz0P/igP5ieztlq0w1weg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=KQRqzmjra+gnNr4e3eVT1aWmSeG3KdKCBQVNaWJ+eA0=;
	b=ljG/dmfCtI1FpZwVA9ssIqRYECwOONw7+eilHGCxQLPtmz01RV/DPN0rj1YLLG66/2gr
	 FkIwmUWq21K5xfHU1jSgd22X/tZfx/cAGvkUBvNvwPFzLFxrdgU40/R3oCSNFFPoC4oo5
	 c42Jq/O84UZC+K+pQulixIpK/JB9kPeXF89xyjNa0dvZkD7sJp5SP24Q3yJWxeozCUtrd
	 91TS01VjHfNLimLyEvJZ/0OUQMLVO72CtM2tJt5zhiHWFPrTBRD3gKheBN46bRfH+XgvX
	 7zzZ8mvYI8sxvmLZTq3J0TElqZL11BW2eiPtC3mPLWO7nh80oZJXWPvVodJ4K4huxMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UnIEkm4b;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CDC6606A31C
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 16:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CDC6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UnIEkm4b
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3866a784546so15089536eec.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 08:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056692; x=1796661492; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KQRqzmjra+gnNr4e3eVT1aWmSeG3KdKCBQVNaWJ+eA0=;
        b=UnIEkm4buWI241HfKdWuuT7WBzjslyiRqfNhojYWvBryYbaqXfh9Gq0QATkvgKnK3q
         C0J1x2fobueoqTqL1oFenn1q3bGYbw65R80jFXgies9gTuWNOLl5Rn3GDAqZ/WzUQmRI
         U7TZMi6ac76e2QS6xdZT5ryLnF3ylW5ZVL9dBH0tFxqNxDK1PTnXrCQE1Kqk3RYG+fX1
         nOPXq4uXy8bYvhcX8jfVPaudURdWd9qXA6BdoRuLh4reAsBvNWZKE+Vme1r7Y/5/IKv8
         n2A2RisHf8iqZhK+2OYW5PO7l22W2DS0V6/3vsEDPMYFuhBpkYwuAu81moIL1tEGa1Xk
         O95A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056692; x=1796661492;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KQRqzmjra+gnNr4e3eVT1aWmSeG3KdKCBQVNaWJ+eA0=;
        b=noZm+Nxiszok7EvZobEMHZjZVgEE1dUwNHPFCc8Q6LcByC1FsUQ3Dymax5yHW0cEAH
         64WsO/gauCwcXyIGPfB4dBOCmVf+ZGfXniIaRXKV8iKd67gXKW2gswenLM385VDBRIdx
         CxVzobpGhMP0QuTBz6N87iPOrZ931XmaEinfkgl2y9vbLpJcU7y8UIHKOTq/WIUUA0n5
         8SwgM1f8C9l9swUv1mjL+7kXZ1XbGi37QEwbngLP9YFED+tD7Ypt15+QOqXx7ab7fJst
         ONbCq+o4+3Ddw5/os5tZmzx9VSvcW5bJVCkRwGS2PFl59ocrM4pBUt5EFbkqeJt/i4iI
         ymwA==
X-Gm-Message-State: APuU4Z9rI7Ef2iA4kARscZQ+sW5VLHxU2fB1QVDzc/rAccPfYNgo/VVR
	a5k6kAo1/gKCfpToxIz9LmmvoYBhmyj/AtjxT5mItexcozAMS/fP0JEegwEk4g==
X-Gm-Gg: AZFdTZeFqLPlLEpMv+qIQ2HAsQz0hHiYUqw7vhApRHdhkrxpLiQZzvW6YKTSNrYBgGo
	4mLmYEIOuSoN5qIXq8sefBuL6SSFN9oCbANC41r8JOeE5rLD/frrc4CI6qK+H+OIGnujckCzn/f
	bhxBTF5Q4wQbnEWZxfX/4fjiW7zQ4VGks1naWRfC9+brprHuNEf25/qe/nWu6LNmwjnLLedfiiW
	c36g0Vfnsme+kpQ46VtFc9TkScUbH2Q1b6Y/A/EJvNCClL+HOUPHCDtjqCQzlgj8jGpVyXXRvxV
	jJA5OgWg25M8rwEZ3hc0Ne3qd1p+eJjwYGRBiQLszhuSuz6BIkuseoxHyaMA28tubTb/95l5BJu
	HcVgblN9y+A73wdu+UNKfSXCI5qIT8llNwsmMHiL3eVK1y+LHA5Cd++uaZOrU4DRcJtpU3RW0QF
	jncqS8CyWN4L7dKp75avyrhSzdA1LB/S/ykuob1+tZn/nds7dlT4fgcXqs1AmgCPzZUJdqUp8FR
	aOUDTtALiecDxgAuMZ9nN5EPihbHdOIZiGKVDKgb8xN11WnUzh5X6SxzDnxEQ==
X-Received: by 2002:a05:7300:1c17:b0:386:a105:fa66 with SMTP id 5a478bee46e88-386a105fd17mr27642974eec.7.1796056691558;
        Mon, 30 Nov 2026 08:38:11 -0800 (PST)
Received: from [172.17.0.2] ([20.171.33.124])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385d2b93dd9sm113659700eec.24.2026.11.30.08.38.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:38:11 -0800 (PST)
Message-ID: <6b0da673.b637b9d2.21af8a.f353@mx.google.com>
Date: Mon, 30 Nov 2026 08:38:11 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5442817933346561022=="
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
To: linux-bluetooth@vger.kernel.org, manivannan.sadhasivam@oss.qualcomm.com
Subject: RE: Rework M.2 Bluetooth instantiation using the auxiliary bus
In-Reply-To: <20261130-pci-m2-bt-rework-v2-1-922fcad88987@oss.qualcomm.com>
References: <20261130-pci-m2-bt-rework-v2-1-922fcad88987@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5442817933346561022==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1226727/

---Test result---

Test Summary:
CheckPatch                    PASS      4.31 seconds
VerifyFixes                   PASS      0.08 seconds
VerifySignedoff               PASS      0.08 seconds
GitLint                       FAIL      1.30 seconds
SubjectPrefix                 FAIL      0.37 seconds
BuildKernel                   PASS      31.09 seconds
CheckAllWarning               PASS      36.19 seconds
CheckSparse                   PASS      38.78 seconds
BuildKernel32                 PASS      31.75 seconds
CheckKernelLLVM               PASS      33.18 seconds
TestRunnerSetup               PASS      717.22 seconds
TestRunner_l2cap-tester       PASS      14.65 seconds
TestRunner_iso-tester         PASS      13.38 seconds
TestRunner_bnep-tester        PASS      3.15 seconds
TestRunner_mgmt-tester        PASS      89.81 seconds
TestRunner_rfcomm-tester      PASS      4.38 seconds
TestRunner_sco-tester         PASS      5.46 seconds
TestRunner_ioctl-tester       PASS      4.52 seconds
TestRunner_mesh-tester        PASS      4.48 seconds
TestRunner_smp-tester         PASS      4.29 seconds
TestRunner_userchan-tester    PASS      3.13 seconds
TestRunner_6lowpan-tester     PASS      4.35 seconds
IncrementalBuild              PASS      39.64 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[v2,3/5] power: sequencing: pcie-m2: Create auxiliary device for the M.2 BT interface

1: T1 Title exceeds max length (85>80): "[v2,3/5] power: sequencing: pcie-m2: Create auxiliary device for the M.2 BT interface"
##############################
Test: SubjectPrefix - FAIL
Desc: Check subject contains "Bluetooth" prefix
Output:
"Bluetooth: " prefix is not specified in the subject


https://github.com/bluez/bluetooth-next/pull/1255

---
Regards,
Linux Bluetooth


--===============5442817933346561022==--
