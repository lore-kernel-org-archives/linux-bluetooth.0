Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477764;
	b=Io00kLk1FB59bklyNE/bRIgHL3JRPcKLsl8atutOa6sUZrgIxwixJHSgvmdGwbUpwWT5
	 uq0ugN6ET09Td9XxOQNRz4R+U0LtNBkQuLi5CqyVX9VtaxQMi8RkArZxSBXOjkfEaumsy
	 iY2nKkYqlHPZoJJF/VzHnRIarRhln+NIOLup5EEPj7UF0KJuHYbqx9hvaZv6SmMbhTe7O
	 CirjNXJQq6C43BgnlXU17ktHjn2proMa1VDe9B8nBG8e/5xV/iVGtrfEHKLags0tnF/F5
	 RuZBNKfClDQ52mg4hOVJaXLxAz6ruO3/LYu5PnwpAr9NO4d03yJaKVXgVaY2/SW8tqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=HlOBSdmG8q3K+5PHYyeiT2MD37zUDa63vPk9ABn6S74=;
	b=cKd2lHuyu8Y6JbScbKRXP0J2RMkqDW3PPKNoCicYRLAEGdaQn5x6KZZg58Lw8b+cpaTz
	 TfARdflFsoSRrqrsZMxBf2k1d+OwccaimDRNR4MCJLDSum4wmj45QYVEAsg4C+XM7Ba73
	 Y/q3++RocnCwmiuVfusPRPIbG8wwYaqYXC0cBLpBHwnUUFpwI7VNmuqIA1dZC8/FQEXjS
	 jMvUVIIn4c0Is3fEWgFzXLr4dYvQ0wqGKcHdWWvFafzjGM6ofAfH02HNrqKX+WDHpxoY8
	 9wtOnJaGs6i5QxEpdvF5tv2/5LTgjQoH0xvhmUvXLEIiAgHEfg0goQ4BQqD2alIxUnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSEznHOD;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 471E0606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 03:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 471E0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSEznHOD
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1b324c772so136353a12.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 19:22:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797477763; x=1798082563; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HlOBSdmG8q3K+5PHYyeiT2MD37zUDa63vPk9ABn6S74=;
        b=jSEznHOD/5MKzjd3o/jbxK3Aj1hJUaBTmwlj/kItiuJf39Gfkm727wTkTKvBdwORFJ
         dzOTTQtfY4OUzl+huin1WvF3Lt6x+5Pi4xsLMB91/8Y6mntTh6+Ktm0GdMt+HJAF4GTU
         KPh/GVuPsJfqfhMfjtYCVMRKwtp6Th4TNS41BmoiHMjkZW2p+M6I7CrO1x9wtNIyz5T2
         r+A8walWCCX0KU5jDdI809QvTsUzWdbrCNB14Md1iYWNqnQomsvKx6NPGEm7FRFqtVdK
         cSmMT7Slzdpzb+BENWGe0DvjclDYBNrpORFXNU9CgGz+boiAhXQ6fZlll7WMfiw8uWbQ
         sflA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477763; x=1798082563;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HlOBSdmG8q3K+5PHYyeiT2MD37zUDa63vPk9ABn6S74=;
        b=s1ds16We4MhaZB+/8n+3BnVJbGFbk2Cpvp18JSEVStSCdVoJ6tqRsyfzTl3SnkX5Gp
         pCyphzSQFb1kJudisVilPTu0LVyWLNrvXoISNV5wFCUiwt7MO4K0pyGfzu9Spf9vhA1g
         r+1hYCaDT+G8BKuJwRQ25068vOecjoOZH7TTONs7AAWVLP2Udpv2la5MRMZPt0RfBRFL
         aE6LDqRFNNLJvYZ5Z+EGTtWt9XoKYyx4JKq2nSU0UGbK9eEgtlXfoSWo8MQDiPMRo7fZ
         9+0L6Qd9JKRWwamnQ4ymA2ZyLWatIGR9nSjpFGkSTSUHVtIu2LUM7ybuWKFWI5yo46aw
         uLxQ==
X-Gm-Message-State: AB4q+uEr3vu9gAjOnISC0v6FxJxbyQR5Z3u52z3+xw3cWx9P6fqgO4hV
	iQLxPVyEoIQZfhMwUAX5bjgL1RhLNnSgagzArEo/iaRY69XbNO0GxaIqN5u4iw==
X-Gm-Gg: AZFdTZdnn8uvOcGV4lFQwJvEZ3ndfvw1wDpSu07Legi8c0a8xz4+ae2U+rPpkiEWOW2
	MstGXMHt9zRd/3bxPH/OSOFKZckBRaCkK5SRRZtlRMS/6gbpoAFUXV9iNBKRPAe3AYqP9vufJFT
	nXjQkqk8jp6jP0HVcL02qbynldUw+IgczJ9I9hS2LY9+QzwgiksFQSUqdgJTYBlv5WtUHGAXEdw
	FufzrgZIZf0XJQexVMO7vfId8kngc2O3F3Og4CQE874J5eSFhhHdc5jxEvZHuV+O6gypwSuzmiq
	bhEgFdIy3JYQKW6aAp5+CIhK6i0I+j5s0XJsdLmsJ+Cd0/hh9Bxg3FBR4+BNsxGX0aJT7HjnMkL
	nHOwK0rU+zlH7TkwH4E8F6RdDVqJpw3/d23yEF3xdMiE3u34n/xXyxlnoQlPO51txSAQoEJgOgg
	pX8uKs+pansMU2khP+qi5QwvHwB6FA/sKu3dpXY5jQUDsbYVUQfGHmg4y4ihDRqJUDkmDV6KidX
	Guxu3zihxy0LV1MUDjZVDRtZ1q9lWe3P5fZJ5gJBSMfaLgZ80ghY1wxn94aHoxYSVzwHPWVN2l0
	5X7P7op1jkMAWKlUApllywAbyAkil7eoDhiOQk5FuyXKkXdakiPwh4gbWJ+Fk0wUZSrBMrcirh+
	fQ5jStw==
X-Received: by 2002:a17:90b:3b8a:b0:3b3:be94:8ddc with SMTP id 98e67ed59e1d1-3b96fe5ea41mr372339a91.12.1797477763318;
        Wed, 16 Dec 2026 19:22:43 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-91.us-west-2.compute.amazonaws.com. [3.42.157.91])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f51ba87aa0sm38142555ad.76.2026.12.16.19.22.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:22:42 -0800 (PST)
Message-ID: <6b235582.da5ea81b.316b83.d6fe@mx.google.com>
Date: Wed, 16 Dec 2026 19:22:42 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7741709881096068393=="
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
To: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com
Subject: RE: Bluetooth: Fix discoverable timeout handling
In-Reply-To: <20261217024147.512909-2-luiz.dentz@gmail.com>
References: <20261217024147.512909-2-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7741709881096068393==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1246158/

---Test result---

Test Summary:
CheckPatch                    FAIL      1.05 seconds
VerifyFixes                   PASS      0.04 seconds
VerifySignedoff               PASS      0.04 seconds
GitLint                       PASS      0.15 seconds
SubjectPrefix                 PASS      0.04 seconds
BuildKernel                   PASS      20.50 seconds
CheckAllWarning               PASS      23.32 seconds
CheckSparse                   PASS      24.54 seconds
BuildKernel32                 PASS      20.60 seconds
CheckKernelLLVM               PASS      20.81 seconds
TestRunnerSetup               PASS      484.52 seconds
TestRunner_l2cap-tester       PASS      14.80 seconds
TestRunner_iso-tester         PASS      11.73 seconds
TestRunner_bnep-tester        PASS      3.12 seconds
TestRunner_mgmt-tester        PASS      84.64 seconds
TestRunner_rfcomm-tester      PASS      4.41 seconds
TestRunner_sco-tester         PASS      5.40 seconds
TestRunner_ioctl-tester       PASS      4.47 seconds
TestRunner_mesh-tester        PASS      4.41 seconds
TestRunner_smp-tester         PASS      4.31 seconds
TestRunner_userchan-tester    PASS      3.16 seconds
TestRunner_6lowpan-tester     PASS      4.35 seconds
IncrementalBuild              PASS      20.04 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[v3,1/1] Bluetooth: MGMT: Expire timed discoverability on suspend
WARNING: Non-standard signature: Assisted-by:
#148: 
Assisted-by: OpenCode:gpt-6.3-astra

ERROR: Unrecognized email address: 'OpenCode:gpt-6.3-astra'
#148: 
Assisted-by: OpenCode:gpt-6.3-astra

total: 1 errors, 1 warnings, 0 checks, 377 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15100732.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.




https://github.com/bluez/bluetooth-next/pull/1399

---
Regards,
Linux Bluetooth


--===============7741709881096068393==--
