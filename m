Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463210;
	b=hwG3/vinpPvdzcDEIMrik3Wg5Jr+tuVjgwG8Kas2/EIa/s4oVbRv2LI+QKgWSrwrA/w1
	 cOk+G0NotQO5iMDGzgA7KaPUhnCx9kV4ZQhxFXk5vtBDUtJ3aROfh41mNM1ZeNV7Kn2/g
	 2Jw1DKw9VTymCoEMa59Xvfnoy4IepuPBAayWzccC5aNJOQVSriWpwuqJkzsScASb1QXbz
	 gW4KNe8xtwA4TK81pIcOySubTdQt27ogcdVtE9trxZlYP+yfTsOIf43rX5AfsThIStaAF
	 dd/WPkvsCWFKX9goWhxMfD+WHFk0YyGqipVthV8aqRwld15/Kq5/fYmA69k111lcUMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=vp/wGsSnMYtiyXAn7LfhSzXiLDuPvaqzquk5ym8yq5U=;
	b=hzZgolezhtWSjnjDGU15li5tCr4WD8rzYq1l/e+W3PKktQx6gCyaOA7Wz6kTggh7mQw/
	 +gU2ZjpIYLXvo10F0GqWl4pM8WnjdalYwuAXwFTAaIIzzm2T7lGyawlymMc6Usaz6xFTQ
	 Tar4optUI5JlVSkaEkhdlhXbWQVrdWeaq3GiMpEyi9zkmCuMqJG+sYf5m+8g8USAaPOLI
	 LpDlie0sdCohYgnhNFIcxAURkT4rJL8uuKy8g+x1RtkgHy0s0BSmto8niTUYYASCB8Zp+
	 gNo0k5AX0zUYqPzfRWHkRCQoXba5z9ie2+HsegUaKsQIWRdMx1zaLkj4VEQwb8A/4HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xCLiNqbB;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19209606A320
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 23:20:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19209606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xCLiNqbB
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5569551d19dso5886861cf.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:20:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797463209; x=1798068009; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vp/wGsSnMYtiyXAn7LfhSzXiLDuPvaqzquk5ym8yq5U=;
        b=xCLiNqbBBcvzY89heBwFarhJMyURAa+5yYeBDxSBZZhfRjCh6EafMQ4yPG1ojFpngg
         pXJDnY8rUXLEFZRCDtMidKo7eHuVlay3gV/vPMivcao3Z6J6dpk3OX7DW/+6EwhA8K3s
         OcFsfK92ftLPZcNX4sM1a+jB//+aTKOhpCO7I3fvLrYohTn4w8dULb6Jn48wGWDAPnxR
         daaFbVyvWkBG0dC67MHoz4X6cqsSE4fKHETMavqh1TID3oHNCAYufaePA9xO02IP/EHu
         YxJ/PRVRHR+XgjVVsfseSkcgdNUg9/zumkAVQFWQcOlbpLWj6JUxGiK/pFp5WgefiT0A
         qDqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463209; x=1798068009;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vp/wGsSnMYtiyXAn7LfhSzXiLDuPvaqzquk5ym8yq5U=;
        b=YrG+aKjJQkVcsyXy23ehl1P4KPIWaGG37GITB9hIeX6ZPlSxYgKaRGiE29e9bomy+u
         4CaAOSD/X8uQQqeSMvGy+PlaUE20cHHPBrHk/1TOtPLCAgP7/e33Lttn9sk+EpGfQDO/
         L5jWR4DDH5iBj8ghfPSwphCRNu9rpSlPYV9WRXd6Ywrjk42T9GfX1eEVrP0wAkjQwAIi
         tv9NFTdNl/a3Vn0L+V0uWVol19j3Taak3MjmSVKNsZJm2tjpl2BRaoFTRWhP7dhu/gT9
         VMjI/V9bSfOOvR70q+LDBJSg1LHF7RhoYn1kdnFUFOIEOePfToCwhAWrHBO+OzxdsFSD
         H3RA==
X-Gm-Message-State: AB4q+uGwVF9nteX4EepdPlMw06y1IKyiS9Fws32EyDzYFZEsBuAL9qtw
	fr5Gon32e5WKZBdxpM+TDf7RyNwnp3D9D8DDGIooZNcl3QfwXOKTSJUzsoDnmw==
X-Gm-Gg: AZFdTZeOozlUTd6lnpJyrDytCMifjTmzTGduYby83GlhHwLKSWIYLkE20jWNPQGuqDZ
	8MOMmgSF97atSOPB7+S5F2DcaI5fBsKn/4guqC1MFSlp+SbdgxThYd/UuFYWh2OK5Hed85ebJMt
	1dogpcL9kXIP98DNxwutUFtjdk8FYl6QslI2frRWnuRLxGBJgHC+EM2vvHNJpkU51GZ8ZRY+iIx
	ipffsuh0fQONwLGFK/YAreUx+Tsq7Yta41vI22OagT+Dur0sHH+GkGsex7QmCLlVnyjDIwhGIJH
	/PlQ+Rjt/k40meC2IROHR5OEY21XPgH9H+LtJmQ+T2Hu+yISFB7D1i5A3Ejar/2hTuhQiHVLDf2
	/UmZ9lM1MEKSBgGENcLmBZrk0HD1nR3NNW/O8wJuTmHi4FCt8Z/CsDLlPkEl0GIMFLghlxsn7V/
	4WSg7lSoi6lDdZPFZRlXL/CXDyFE9gJ7Xy+XQ5U8pKizDFM0yQg8hy5rYdFJvy2NSKDCUQIi/be
	Wbw6Sr1AFmMpSQobGyYSFYwgE1TIxSAp1lqEtsVQ+03eTimSf+3a95PPcIqC8Nw4dukoU/P7kN7
	0sqIqLHF+z8Akrn+vhD+mLLRYpWm
X-Received: by 2002:a05:622a:1650:b0:55d:3347:813a with SMTP id d75a77b69052e-56048cce659mr27443781cf.27.1797463208674;
        Wed, 16 Dec 2026 15:20:08 -0800 (PST)
Received: from [172.17.0.2] ([20.55.15.104])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b170dsm31011441cf.18.2026.12.16.15.20.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:20:08 -0800 (PST)
Message-ID: <6b231ca8.c65c6f2c.1ca974.f36e@mx.google.com>
Date: Wed, 16 Dec 2026 15:20:08 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3014954005347561072=="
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
To: linux-bluetooth@vger.kernel.org, pashpakovskii@salutedevices.com
Subject: RE: [v1] Bluetooth: hci_event: keep unrelated replies from waking event waiters
In-Reply-To: <20261216170531.409171-1-pashpakovskii@salutedevices.com>
References: <20261216170531.409171-1-pashpakovskii@salutedevices.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3014954005347561072==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1245768/

---Test result---

Test Summary:
CheckPatch                    PASS      0.79 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       PASS      0.33 seconds
SubjectPrefix                 PASS      0.11 seconds
BuildKernel                   PASS      31.57 seconds
CheckAllWarning               PASS      36.24 seconds
CheckSparse                   WARNING   39.41 seconds
BuildKernel32                 PASS      32.36 seconds
CheckKernelLLVM               PASS      33.97 seconds
TestRunnerSetup               PASS      787.50 seconds
TestRunner_l2cap-tester       PASS      16.01 seconds
TestRunner_iso-tester         PASS      13.49 seconds
TestRunner_bnep-tester        PASS      3.17 seconds
TestRunner_mgmt-tester        PASS      90.19 seconds
TestRunner_rfcomm-tester      PASS      4.60 seconds
TestRunner_sco-tester         PASS      5.73 seconds
TestRunner_ioctl-tester       PASS      4.73 seconds
TestRunner_mesh-tester        PASS      4.53 seconds
TestRunner_smp-tester         PASS      4.46 seconds
TestRunner_userchan-tester    PASS      3.27 seconds
TestRunner_6lowpan-tester     PASS      4.54 seconds
IncrementalBuild              PASS      29.83 seconds

Details
##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1394

---
Regards,
Linux Bluetooth


--===============3014954005347561072==--
