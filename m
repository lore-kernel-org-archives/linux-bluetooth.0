Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056445;
	b=ScHx7CLEzJs8F9NTQCaATNV0ra11vMr1vcKcKi60VQZLrCvzShP4OezUow8ArG7t5f/G
	 jDXoBSM47OybxNHEMBdOGEIB+kgKhtlgoZnvJ4zl7F8eJILObSCDDDIt7WwXYRyfvhrP/
	 apFZZEunRstZNo4QyD0sxbkCBwhJJkj2OxS/LuwaaYSwTUtDKuw1VZzCTiyLLTvb4jCTG
	 ohT9/UpxRqddTHtYaHs28mD383e6J2ycMO4no2f8wFk29olnLZ0mwy/9SNzoOJcxBjvfD
	 o7Z5l3feXFWWkoS9j+yVGeGyXDVuNIJcPdouSmaTk4peTFUnlDsetprGf3gHaaCLZ/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=OhH2Q02TCDPyL6OGTE3EhcKHethOs9jmDngpcLSGs9o=;
	b=DYTc2/prNPYn+7jzoBAXmAnT7i39w5CbOlv+UByUduR4pcQsvLdFyYDK2iId3RWOyd93
	 qBsdMrnj6hpeEHxy/mk+kMT4wTk6uFnxKwRrYlC8vBSlUQY61Z+PhF6Q6IPlNz42qiirz
	 xNksH5YqTzf50LuuRTpBuYNSIMeD2c5SEEmUynYe7Q4vHlsG4IzFDp+zX9FsVliqnpjSw
	 4OygVeUMSssZLOHPia1Y/skoYOK+o0bR0YornGyKmp7De9VG0ImsjtGKMlpZCiytE3gia
	 HPGiPHrXgRVqq3OfPNJuZY7l9qqGwodPiPQ2tvLAJGhAnNal/iz1IP+JyGsc8W9afaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IsXA0xL/";
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 384CC606A31C
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 16:34:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 384CC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IsXA0xL/
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5569551d19dso120516221cf.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 08:34:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056444; x=1796661244; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OhH2Q02TCDPyL6OGTE3EhcKHethOs9jmDngpcLSGs9o=;
        b=IsXA0xL/6pn4Trihz2GIVO9FW3lxq/vMByz8vsq7r1UrkWruyN+J1lTK7xtcgfRk4n
         OWKY69TaOnpL6wr6h3ajMP4vNXaFYdlrjOQgsLPUWpqZPbFi5p8pvGiGdS5WQijSGrC1
         qRv2ZDH9TU448JL8shrrDGzQZQPdDohbDNG8ezYqOSNmQLK5emY0MyAihbBsJwhUcnMQ
         x/rXNbNa19B8UZxQkfv/BMK/pWwCJIc4g79viBx8HhUwKh4MiL+08fWh7LxDgv850WGq
         GDNLplJrlKcS6vbV1nMtlNbtOGPP3RsM0tjzsq5jIaRRN5d1JfLm/7Jw6MNxUiYEJUKF
         zfMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056444; x=1796661244;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OhH2Q02TCDPyL6OGTE3EhcKHethOs9jmDngpcLSGs9o=;
        b=ZkC2FJvDT5iAwV5Z3RjWBhapmcl45Uz956zp1Eh2lFqmWZGwclWQIbDrBUqUWxB7Qh
         idN8WBwwbg8zuRZeD35v1IMO6FVxFPDjYxgP3ZBr6IWKKrpnUwEnaX+5iOZbNrAPSRb0
         G49FPk8256kiixaH5ClLb9XyqTG1VO8WcVK92RUSPs4/y1G0mAQd7npdGcUrlbz8b4uv
         aPrtzIAPo3LkCPwbwJq2rFytsLFzMeWMpr8hW5AkdFT4cld8AVoP9jk1O4r/OR3jma8I
         ym7Q7mBvndNYX8Q78+IcKS6+a1rLZQGHGOV/jtmHSX+qAr+n9SfYa6FwyjStA/swsxpx
         EUoQ==
X-Gm-Message-State: APuU4Z//Jpi87BBAlPnIACcxg01zNfX2CXEG2WJwbiuE3JAGyVAvvhkM
	o+Zr+WVh/HRLzcpR1fZ4WItkqyN//sHr3Q4ro6kSaQcsyJhfbN8PlPooRiYUWQ==
X-Gm-Gg: AZFdTZeU7q7tOsImAktwzLli4/vng+q3LVeRVaZ469iH2USxSsP+2pib8oX7vSzikhq
	bZHWmJrcCosBLnosV9Wt0e7VbK+IVtSpenVUpeOBV5cneXwaI7A+D20kPal7/bZs40yP5IZaUxa
	GPVsjrBFx+5l4dCq8ly0lTKQRxgVt1J4odWXxynqWc0wOm6zRMtnu+TUUdVsLdBkDja5y4TLvxG
	5SHWmvn1HLz/OZwaq9GXPjbqHOl8qV/lyGBSaay3bLzCIor9ixWodYu+Gs15/EHbcHqSlpRZ32i
	cuM/q1Nr1bubWThqZhXqqpuJOMajaTXXNkojkTjH6BILE/5mYBFIwD4pbFGKbtcP2Zhb8OWQOq2
	m5CauVp0jSYGwPwIaSggKqT2/FD9hw//XzY5mCHScyustRbJzyfwBq582rS6q+fjKRpnMmQB01w
	3mWwcriSKK4E2cveQ+2Tyahx8nSlHgmmDZnypW5E/uQS/maQRCVBWpiXyeqfv6/+kprKM2CkPfR
	kqG4te2NxvriQANbMLxGy18wtunbIaGTI0J15xIPfWFHN2sdHnYZQP+nFbCj7s=
X-Received: by 2002:a05:622a:e19a:10b0:55d:bdbd:7da5 with SMTP id d75a77b69052e-55dbdbd845fmr221662991cf.29.1796056443879;
        Mon, 30 Nov 2026 08:34:03 -0800 (PST)
Received: from [172.17.0.2] ([20.115.74.176])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7884d01csm285474621cf.21.2026.11.30.08.34.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:34:03 -0800 (PST)
Message-ID: <6b0da57b.b96af62d.34953c.4901@mx.google.com>
Date: Mon, 30 Nov 2026 08:34:03 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2443117713760688784=="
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
To: linux-bluetooth@vger.kernel.org, kiran.k@intel.com
Subject: RE: [v2] Bluetooth: btintel_pcie: Fix RX hdev publication race
In-Reply-To: <20261130142944.251379-1-kiran.k@intel.com>
References: <20261130142944.251379-1-kiran.k@intel.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2443117713760688784==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1226931/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.79 seconds
VerifyFixes                   PASS      0.13 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       FAIL      0.33 seconds
SubjectPrefix                 PASS      0.11 seconds
BuildKernel                   PASS      31.03 seconds
CheckAllWarning               PASS      35.79 seconds
CheckSparse                   PASS      37.69 seconds
BuildKernel32                 PASS      31.18 seconds
CheckKernelLLVM               PASS      35.14 seconds
TestRunnerSetup               PASS      755.51 seconds
IncrementalBuild              PASS      29.66 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[v2] Bluetooth: btintel_pcie: Fix RX hdev publication race
WARNING: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#105: 
  Oops: general protection fault, kernel NULL pointer dereference 0xc28: 0000 [#1] SMP NOPTI

WARNING: Non-standard signature: Assisted-by:
#124: 
Assisted-by: Copilot:claude-sonnet-5.5

ERROR: Unrecognized email address: 'Copilot:claude-sonnet-5.5'
#124: 
Assisted-by: Copilot:claude-sonnet-5.5

total: 1 errors, 2 warnings, 54 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15038020.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[v2] Bluetooth: btintel_pcie: Fix RX hdev publication race

13: B1 Line exceeds max length (92>80): "  Oops: general protection fault, kernel NULL pointer dereference 0xc28: 0000 [#1] SMP NOPTI"
14: B1 Line exceeds max length (97>80): "  CPU: 0 UID: 0 PID: 904 Comm: kworker/u35:1 Tainted: G C OE 7.3.0-nvl-ww44-2bkc #2 PREEMPT(lazy)"
15: B1 Line exceeds max length (141>80): "  Hardware name: Intel Corporation Nova Lake Client Platform/NVL UPH/UL LP5X T3 MEMSKT RVP5, BIOS NVLPFWR1.R00.3414.D22.2610141025 10/14/2026"


https://github.com/bluez/bluetooth-next/pull/1257

---
Regards,
Linux Bluetooth


--===============2443117713760688784==--
