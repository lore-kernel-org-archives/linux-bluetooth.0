Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662523;
	b=2GA487RsOhhk13UH/jEDkUbuBunDcM3JUu/2yEfYIg9TF9AUcvqwxS+wuGbpFpt1Oz/S
	 6o+2NKZeLIBs/iKRpgaEtqT6jCyVrtOhCULpwIuP6AKYyGKWhc8ZPqkurlOLhvyVFgjz/
	 KaLOAeM6YcSBUEuGvGfCuaRKuJ8m99uvzQzRs0dJne+/zKlWNkntq/6grRcaPgZQBpN0p
	 2lclhZ9rFIdgIehWKMPR857Oa/o8W/NmzHIdkUF4iAKK6mmMVIHxwcGLvmAIp2zCa6ENd
	 oyoi2PPTx4/CiOzrfrFVVzKiBnRnHPEV/4T8Arg6ugQZF7hV3mDS1PXeA3+c235toFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=KlOhnET9doUJRPiDDkOwasi51tuMw6//fSocLvrdfkc=;
	b=ISpeshJE9C/yd06rw8FQGCfyqlIug8a+AGAX3f4LEshTaocH2GipCcXiQpGJF41L1Db8
	 sUmwQA0/c8GumIVtGD/y0gPCRhbTyWQBd8nj2jE9tmn9hBFjxLqXnwAUBLJV9bXFlq9jy
	 +DpYg/QchEmqPwxiqQ2dimANuZm5v7hddMXEVzEM+7oadPyh/ehNClTMJVkW8U0LpbkI+
	 /fgEY4C+K1vjDeWHpmOmf+IzRD0mIVE1T1rXjuSAssePVLkdhhG1zMFhJV6XAXGu3wllB
	 QgBV6bwEgsJgNeizr202ESWoyMRxCMhE8NBYStxBfZPZNh8YfK0xF/vCSdtijtDIj7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I6YgXTKZ;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A803606A31F
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 16:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A803606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I6YgXTKZ
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f02f04a426so27789665ad.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 08:55:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662523; x=1797267323; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KlOhnET9doUJRPiDDkOwasi51tuMw6//fSocLvrdfkc=;
        b=I6YgXTKZ7Dh6hxlEFL5ZYKKYzJcPZvalV2DrRvMQct+cLj3vDx9epNu9YKQcZS/Dj0
         EZwK4esDvIoGr6KFMv/z1+QY4ptfaM/O/YwiyqpqaEr0m2WQxXDonm3Q112B+lLd3nV+
         xm+p5Dr5CHYI64dr/VpkjRRxN16tlqEee5oW0l1ZFeRw/N5QcJif6vjeX5mT6yu2mSpU
         0qAmFDhwm5a4qKr6lpD995V3UdR1Abnj5hQsSo/1Tbjw05hnLGyeguYsoNq8imkYn6na
         16jLV+NrUcMmWF0fVK19vBzL6BJJQgYdr4ropRLl7uhP0GKBwc3CHqH8OJM0lfhsk4l+
         mlhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662523; x=1797267323;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KlOhnET9doUJRPiDDkOwasi51tuMw6//fSocLvrdfkc=;
        b=2xJkh6cXIbj5Imd5paTsdfAStBC6uNm37J5GDy2nt5F7PS4BULFMFuaYm3oUxPljgT
         A6GLHHGWkbWoson/clzySFMz/jrMirO29jl3z+luxfnf3qGegyiNShbDaZD5G4+WiCxc
         0O/0Vf3mmSr+ELA+oCuxqA8nfR3owtaNJojJxFqAwNaQjUACdbbm551nSoQDEwhwOumF
         VgKRAqkbyC2s2p4n1dH6g3JHQcPeVYOC1mibJttaVd5jHi+idJgs4liziXbvbDbcVFpV
         y3ttyORZC3K0dOHF91H91wBNCkCJyqn1pBBnDi2ecags4tLQOO6od6SBTJhHsnbABo+j
         p3mA==
X-Gm-Message-State: AB4q+uEjt2ZEvG+JalspcNvMzF0E1rH4ZvzrIVCVqvquD4WllY8MjvLu
	bAMqnSV6wTHcwhCdZ5hrfjGtDzaEMiBHOQ2Yvt93DtY9dy5x7QVtbsojajG6Ww==
X-Gm-Gg: AZFdTZd4wrUn1ZkbXsfv/3MFWME1JyykJlSMaZuDsXjD3W/frV89h3uIQuTUWR+tlcn
	m/DWd9zufyAt6b4wZjEhBy2C62Ms3iDKPq0J9K7rNLYr5i8ZRF8kOaCOQ5h64PKb7IGfCzUFME4
	L4kuaZz0VCkfrzZ8yjbER57UKrf13yh3DkD1F5rbe7yuG+Gjq8R/lIpyKI9SC7+ntz+TzlAYPec
	8cEnF02B1RI3kbbRM1onbZ9FiAE2+nD5TdE6FWxtuVZfbWiVlt1t2q5rS8hB5QGpIJbi5tWTnAM
	KuU7taznlujCR5UAXCUKYvhI7ngh/SVdW0DxaCdDa9QdQC+Btd4kEEwgxr9xE2jAfqZ6tJMMIS5
	5QVCJiXFDo9iv/7TiLbygO+ii2vyye8CxD/8noTkT1HKbFtqnC2++BujdgixuV9CcT82kK4A2QK
	1HvpcT3nCMgqLxSjod5S2Yxj9ryg+0N/ZM2Dteuo39OPxpvcqlc8+RBXgv3RYjOnZHKM3tcvgPR
	mSMlg5cDZEEdquZEFTEENHAzGnTQWnS4vlk8ZHx4vNvtpI2g+q1bNdzEb8hJI3C
X-Received: by 2002:a17:902:cec3:b0:2f0:4f8d:376d with SMTP id d9443c01a7336-2f1ba1a1a05mr117340935ad.37.1796662522674;
        Mon, 07 Dec 2026 08:55:22 -0800 (PST)
Received: from [172.17.0.2] ([74.179.63.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7961aa5sm52808155ad.61.2026.12.07.08.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:55:22 -0800 (PST)
Message-ID: <6b16e4fa.bb6f8a4c.2eb12.17d8@mx.google.com>
Date: Mon, 07 Dec 2026 08:55:22 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1919147906625879506=="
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
To: linux-bluetooth@vger.kernel.org, loreferro01@gmail.com
Subject: RE: [v3] Bluetooth: RFCOMM: Serialize tty unparenting with hci_conn_del_sysfs()
In-Reply-To: <20261207084959.12852-1-loreferro01@gmail.com>
References: <20261207084959.12852-1-loreferro01@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1919147906625879506==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1234089/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.86 seconds
VerifyFixes                   PASS      0.05 seconds
VerifySignedoff               PASS      0.05 seconds
GitLint                       PASS      0.18 seconds
SubjectPrefix                 PASS      0.05 seconds
BuildKernel                   PASS      23.12 seconds
CheckAllWarning               PASS      26.24 seconds
CheckSparse                   PASS      28.10 seconds
BuildKernel32                 PASS      23.03 seconds
CheckKernelLLVM               PASS      25.01 seconds
TestRunnerSetup               PASS      544.27 seconds
TestRunner_l2cap-tester       PASS      15.17 seconds
TestRunner_iso-tester         PASS      15.38 seconds
TestRunner_bnep-tester        PASS      2.82 seconds
TestRunner_mgmt-tester        PASS      84.45 seconds
TestRunner_rfcomm-tester      PASS      4.10 seconds
TestRunner_sco-tester         PASS      5.11 seconds
TestRunner_ioctl-tester       PASS      4.22 seconds
TestRunner_mesh-tester        PASS      4.08 seconds
TestRunner_smp-tester         PASS      3.96 seconds
TestRunner_userchan-tester    PASS      2.87 seconds
TestRunner_6lowpan-tester     PASS      4.01 seconds
IncrementalBuild              PASS      21.75 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[v3] Bluetooth: RFCOMM: Serialize tty unparenting with hci_conn_del_sysfs()
WARNING: Non-standard signature: Assisted-by:
#196: 
Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>

total: 0 errors, 1 warnings, 0 checks, 65 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15060869.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.




https://github.com/bluez/bluetooth-next/pull/1304

---
Regards,
Linux Bluetooth


--===============1919147906625879506==--
