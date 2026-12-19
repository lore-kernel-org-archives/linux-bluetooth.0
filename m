Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638741;
	b=EqqSNEqGzF8rArGUaJ+KxrzKdOIGlRiufkkXcA3BgqCJEBxQ28/Av0dS4iy/8Il5IFC3
	 ML3Mgb1ecqJ078LrgPdoj1ce2uAH277Qx2Jcj3uRG4jOzxLmhvykhI5gTEznCYQHo7zu3
	 qepba0H2irsGJRc4YwkN5BDbLu0kUa9qc3SgkrSVn0fLv66tqQvycdHQz1iN9/7zeo70F
	 jQ9Dgmvl34N1IB2UXgArimM/ixQ09fXihz1xMvtfnwYwCw8Luridadh32tCwEno4m6FlV
	 i6MF2DbMU9AYbdeI3nbkFswY7MsKtfOGvQ48Kh8qgsh2pvwMsQGqaC5ohxLr/Bu4u7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=MX2tQ0SJ5ifcmBzCIR/x0mDgRdu8FiHZKFBNE7l55/w=;
	b=uKqJOt1ba3ViqAdQ9GFd6WERvQ0cArW66NZArLwxJylzZcGEOKdslw5Xw3/17ogdstC4
	 vXlLFUi3Hhef/mbUEA2HJwa4j+H+yyzjQ26kxI95uHJeg5u/n98KJeH49WPBIgnIBPFgm
	 cE/IrMHgikMmZpsUU9oSYypd9JNLSWnARKIWbhL1bFYtthnVlzlryt5udhF3fqJQN+MkE
	 /stnZr4MM1VfYtcm3gK7E9RJ7FedvwAiYawGdQoH7+kSpIIjM7Q3sfcEQdPaAh2PbcAR0
	 5ZoN8nDpwkyuallJfk668PKwmoUwu8uDxzthokP3Z8H2P9hIgKcjM0gKlXn1ADT9FAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dDk4dvr9;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 564B8606A32D
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 00:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 564B8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dDk4dvr9
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-86649c36fa0so228807a34.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 16:05:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797638740; x=1798243540; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MX2tQ0SJ5ifcmBzCIR/x0mDgRdu8FiHZKFBNE7l55/w=;
        b=dDk4dvr9BS+OCF69xWBfHAT39ZiOLJh98cYu4JrCbvY2J4wkvnONMGOSk2vpnkua6c
         D4qSp2LrkbAN4qb+v+C1Wj+N7dL6df2ozGMAIqMCjFy0md/f4udkAmDLqH0VDM0zeSz4
         j2fPElRXBYhdBfA4AAaH1X/+sysYQ6k7Wm+hQnZOjx7ILWVSgOfRpIkm5e/XM4rumRoy
         uyh8O0Gcq3E4Y4CpQLUOo3ZCLMdApy0aVNTgDLSJcEWSkc5MkEVRJRqTtxAhwXcQgwx8
         aYiIlr37AIchkM08GVlt/GLobUiUwRcUsDTDvCejWCPjbpGTRNUBV9yNbgGKo1yJtZGK
         67+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638740; x=1798243540;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MX2tQ0SJ5ifcmBzCIR/x0mDgRdu8FiHZKFBNE7l55/w=;
        b=EGCmeafD+2mUy8eaFP4rKwJoGKNqCzNOEIe1O1/c9WZsPEdO7zCc0c321M17MyWT7m
         F3Myb5GLB30DH5gs2Eb/iCsn/3qvDNNpjLB27iDXELtoeUynRSvtH7zPDo1r8hJYPIug
         5nMunegv4dge1o9MElgXEB5657ePmNQUJOMd1cgcj9pc57rzGfTVUk2c7dbJ0rXoyWRJ
         U12bcu/mVoFPcQQhMkyPWg+LEEWcXQc5RV8Gcwcps4BcLlHPPptgC+05ZFSo/1qoR2Xd
         sN/PfhrdMdlf4FnJkcPs3NXiw8e+YQ4gVf6OBx/SEZHoxE/n+0V5B3lrIGdDKx6mssFJ
         cUkg==
X-Gm-Message-State: AB4q+uFzs/JEZGNNLPApdYP6lsM8NYcI/BxH8i1dRPaESfHNecbSreut
	yEbTHc+84xD9ltubhc8/DRyfCUSoBkMhQODBPMC88beM6LuhiyoXkD3KzoFsxw==
X-Gm-Gg: AZFdTZfwMFGl5l17gl/Jd6JYcUqm2L3lMUm3ODlL7WjsjpIp7kC6DG8RUaz99iwC1ej
	D0mviqEFCt6UD0ZctX2e6802BvOUElN/bkT1BoHzDJNo7fixbeFJM6KPFX2UwWa5tNMkMEgoMmD
	APrH0Z4RP42/ouqIXAqFwNb+NZrM2jvw4LZE3hgBXI8C+Cre9y8BWv1EGt3flSVjEddVUuzaK84
	VB5Noz/3V6gCPoYPo0Kj0EUGYSwaiWGSMwiyYSzfI4y1ylobnvsluUefSMRfmjDzbVnZkUo6YhV
	mbiapuIS/pTTEMofDNJLL+9KbmnM91H2g1F1SzolpjQICnosS0LGD3rLNCBlA4f7gxT1e1hrIqn
	ALD63V249cPvwgtvhX1HxGe2UZB9znd+UeNkOhjxc7ecfD+AC9YVCtAf+LsXdXWdu8zRSB+IBR5
	PJHdfejOVi7LHlpGOWKszDQpRxeFlmysidfw6u1FL/4gPuXrh26CSunQO4OA+hW6EQEpi7bRB/a
	x93ZiIZheVOWkVrbu3WjCrtKqvyMl7KmKgamNXUlhxpiaOBydG3NjMqxyu1Rhcny8H6m1ge5xI6
	kT1ctFMB
X-Received: by 2002:a05:6830:b15:b0:866:21a2:af0f with SMTP id 46e09a7af769-86647a10156mr1101865a34.16.1797638740253;
        Fri, 18 Dec 2026 16:05:40 -0800 (PST)
Received: from [172.17.0.2] ([40.124.51.213])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664ceb09adsm56364a34.0.2026.12.18.16.05.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:05:39 -0800 (PST)
Message-ID: <6b25ca53.cd59ab18.13b24b.ca6a@mx.google.com>
Date: Fri, 18 Dec 2026 16:05:39 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6154603913559949537=="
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
To: linux-bluetooth@vger.kernel.org, daniel@makrotopia.org
Subject: RE: device_schedule_reprobe(): core helper and conversions
In-Reply-To: <63512c495d31405b2e1e41846c46cb0f9f804a92.1797606332.git.daniel@makrotopia.org>
References: <63512c495d31405b2e1e41846c46cb0f9f804a92.1797606332.git.daniel@makrotopia.org>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6154603913559949537==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1248209/

---Test result---

Test Summary:
CheckPatch                    PASS      2.39 seconds
VerifyFixes                   PASS      0.11 seconds
VerifySignedoff               PASS      0.10 seconds
GitLint                       PASS      0.86 seconds
SubjectPrefix                 FAIL      0.30 seconds
BuildKernel                   PASS      29.16 seconds
CheckAllWarning               PASS      32.75 seconds
CheckSparse                   PASS      34.65 seconds
BuildKernel32                 PASS      29.05 seconds
CheckKernelLLVM               PASS      31.29 seconds
TestRunnerSetup               PASS      677.65 seconds
TestRunner_l2cap-tester       PASS      16.78 seconds
TestRunner_iso-tester         PASS      12.88 seconds
TestRunner_bnep-tester        PASS      3.11 seconds
TestRunner_mgmt-tester        PASS      87.76 seconds
TestRunner_rfcomm-tester      PASS      4.48 seconds
TestRunner_sco-tester         PASS      5.55 seconds
TestRunner_ioctl-tester       PASS      4.63 seconds
TestRunner_mesh-tester        PASS      4.45 seconds
TestRunner_smp-tester         PASS      4.33 seconds
TestRunner_userchan-tester    PASS      3.18 seconds
TestRunner_6lowpan-tester     PASS      4.41 seconds
IncrementalBuild              PASS      29.89 seconds

Details
##############################
Test: SubjectPrefix - FAIL
Desc: Check subject contains "Bluetooth" prefix
Output:
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject


https://github.com/bluez/bluetooth-next/pull/1414

---
Regards,
Linux Bluetooth


--===============6154603913559949537==--
