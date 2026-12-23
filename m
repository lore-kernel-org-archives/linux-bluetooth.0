Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046532;
	b=DXGmsEykFb32yYrOjFak62TCGHmMvfF7nwlo5CB+jP/ggIEcO4PbqYp0pvihxsGcvUud
	 JuIWBEjBbDxeCOpkSHDWcnZULdd/zzMKbr2shwdhlPZsXzGnWouj/qFtq2clUEx+9Lr1s
	 fQt6pZtFX5vXFXl6REiDHnzS6nT1ocF4fINyIn8ZGKzC/HMMtnRilpytTINJfyjV/iZgD
	 f9iXFsF9Ns7SIuKDyaOrK0l7ZbB9JEVJbJfN9Tv0cusJCw+B4svWM89nhEOFcaMbzsz1W
	 1MD7n3/DRpUtskckK8VWyMJLfdh0YdLw2nZknL0M8QVrDrP3JhxLnccZdL+eeSA5KTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=r3QwZAWaojhaR6tfIKSAsO4t2yRYfFlHjMY+5XqwCCk=;
	b=o+zukemw/UZn3BqX2pIfJxLkua1DGVCM05VkndH+mok4QCmlsu2k/8gIGwzzG/eW1Jsb
	 5arZBNs8EGmwG8FOyiRCpSI8JkEnH9WlgIoiPUurhtl9JR7J1ufDsF9qDA8hnmrmstSaB
	 92PmoN4aIr/AvGvs9BG7E15Gd5pTwYmqgPcRKZ1ZUyROyq4v14rSeN6BJkaHOd3E/Tuq/
	 3iosrgPRJFZW+rj7H9GBQFcHQH+LxCuvPsDrjNYbSUGpC1JyvPan+aXEiYd1jEpmL+p7r
	 2s09AqOHc1YAaRUbX/9VzRsCXUx/EYoNOLyBG1YxpYwI9FuW/hbRI7MUKmIDRwkfyZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="E/Y7LhvB";
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF83606A338
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 17:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFF83606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E/Y7LhvB
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-95302c86c24so227632385a.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 09:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798046531; x=1798651331; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=r3QwZAWaojhaR6tfIKSAsO4t2yRYfFlHjMY+5XqwCCk=;
        b=E/Y7LhvB9IxaBBigpylTd971Z+yLujmqScXyg8lb6cL/Gxa61OgtmRgFXvZoy+hW4f
         JvKT1Un4CyaYwURrs7K8XrN7BjTeSK6ABjwd+xyeH10AQGi0qvYua/R2t7iXAXem/iAc
         8U9g+NgQRxWQdVGTo5wgdXojYoRzeelcPp4kllZBSmBcbkha4L19crOEjOjUwP1HMZUS
         KSjm66weWCHkI1UhcubmUyxFzBRUPJVmMVJIbDwH2PxQOy2iDksSTcC4MSNx1KQsAq9Y
         g2oTztAlgMT6UFAAs58dC3bIurP5g8+sHNkOxfLSfVCUBdC9fnGFGpgX3lBPSiKePtJ5
         RB4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046531; x=1798651331;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r3QwZAWaojhaR6tfIKSAsO4t2yRYfFlHjMY+5XqwCCk=;
        b=mow+s+O9iUA3TGttvi+YvjXAhkFQyaLcT4ECLDsJjD9b/PQ7f8Wq5jcRkngN9l6mlM
         l6DCJ5ZJChmigmurq77rGjVJn0hnbm8tbzbnMTBu7UaMv4Euns5ODXA0mfN56z+bPffp
         sxDil1CtSs69LDB1EO19V5B6ZJWvlRW44TVfgN6yVaSCMzLvm89jV+YDRClwp7NolnpR
         CK9mxd/UrGAP6RWlHCuye3uprqFWQzElDKHWsjtw+2FQlCWkci6O9P8tHOmQKRIPI6+k
         fLfDrb969PHQuDp+WEREBFANs9I814UivVTr96HPcpydnIqAH24Wy52a8tANTtycCYX5
         dREA==
X-Gm-Message-State: AB4q+uE58zSDm/IaE+/uhTdyparN5a/kopJ9+RABMnVMqKmd4XWCZUW+
	IWsqc5q6s/LLq6Gc5dLBpU/dFS5EIjpqy0OarxPuuV0pD6CUzXGQyoX1VdGhWw==
X-Gm-Gg: AZFdTZf8IUnhQicIoPDtQjNXyP1qvICCq9/Upg7PxA/WWNyxM4/3TRhMecI7CXoRUAG
	Ye6yRmbeA1i7rA0qOPJhVKtRL/PYbvqvSO4bkhtwHhDkTn3yso6oquErxr4eDLw5K1QU/emBOfz
	CXEEO7xQcTAj2trXJzhinIHR5iUkWnh/A8ritvHGdeir7DmSnhgjG7a3NwqqGNwVjeJkIE3b5LX
	rIy2tjcytJ17r4MNUrGAREDv0P6t/9TGAzjXTjYjuVWtXAqMMr0exCuIgshRccI9Z0TgFx5PAaO
	qhnD5mBbeo2l8HijPmM7wadcRR3lOObDW+jfDWz2aByNodbCMHdlxvMOOy+YY1TVFzq9s/SNKBZ
	6mm2fuOIZYGYxZuxbg+oRKuR44T2+ugVweK2Avev6Tt52PAqCZ4osBhGcciMZS/oIMcAVgUVq3D
	IpI8OtrOnPjPRmo6pupnV3YvDZKICVkOg3dloTBznsi2ZH4+EotlSBOinwugERRBCkhNdjU06CQ
	SRiwvpjIdE+t/7k6h+POTBFgnr+vvwdMZB4cXINjwCNudNZgfMcwP4NQZOPrfPgrcDhZJXPv4la
	5m/1TFSDxbaImQGKdKrKdMdxy+cMdM+ttvOuPnHW3H3nQ8w/Uw==
X-Received: by 2002:a05:620a:1a1d:b0:955:9510:549 with SMTP id af79cd13be357-9562c5d183fmr1169206185a.34.1798046530621;
        Wed, 23 Dec 2026 09:22:10 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-41-210-70.compute-1.amazonaws.com. [3.41.210.70])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9529c19192dsm1015315185a.33.2026.12.23.09.22.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:22:10 -0800 (PST)
Message-ID: <6b2c0342.e017199c.1f98d2.d211@mx.google.com>
Date: Wed, 23 Dec 2026 09:22:10 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3067518307814936774=="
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
To: linux-bluetooth@vger.kernel.org, bailuyao1997@gmail.com
Subject: RE: Bluetooth: btmtkuart: Don't abort WMT command wait on signals
In-Reply-To: <20261223163103.3461244-1-bailuyao1997@gmail.com>
References: <20261223163103.3461244-1-bailuyao1997@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3067518307814936774==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1252456/

---Test result---

Test Summary:
CheckPatch                    PASS      0.58 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       PASS      0.29 seconds
SubjectPrefix                 PASS      0.11 seconds
BuildKernel                   PASS      21.30 seconds
CheckAllWarning               PASS      23.94 seconds
CheckSparse                   PASS      25.56 seconds
BuildKernel32                 PASS      21.24 seconds
CheckKernelLLVM               PASS      21.19 seconds
TestRunnerSetup               PASS      497.08 seconds
IncrementalBuild              PASS      20.11 seconds



https://github.com/bluez/bluetooth-next/pull/1438

---
Regards,
Linux Bluetooth


--===============3067518307814936774==--
