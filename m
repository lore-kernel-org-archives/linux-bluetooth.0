Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939902;
	b=4beDa3HdQARboIFTZ9pk3NmQhHpJR/bDaxVPOrdsurfVaOoAaqId7DvLof+hpJElG0ZD
	 HjemYuGcwE0Uzsra9Zca9sefXIHwGlnVp7y8mtfUkE7mMT3kFRQQZSNOVSetCJHv72pFN
	 Dyk+DdFMqWuvCjFh8YHUlWB4PWFhNlZbsqJjUqpsf3TgULUleeTys2x9pIZsk4dFrltxY
	 jbprgYBU3jLkm3uICxsE74U/EH385Kcn1e9ZcZERodCopxui3vdSkT15q9Ag/fySJl1nt
	 NPWJMBBvbIztXi7voXt2AqBOnW5/xznCXXP3dWFobV1SXE2BT9leP6skigQITE923oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=hUmbMZEd7yKWsxvxf+hfzriZ+P0+yI4NocbeUfxE0Xg=;
	b=f4vqemPFdsjfBv02kysVRI3qPCWR2uayvi7YD1aXNN1EQHq0FjW2jlud3HiuPoCUNToO
	 jzMTUtDSmLDo2w8FGDQtKyEjk1fgZ8tgDjNFBbbfHb0p8nCgCCQd8J2WWshvBsBUKBmbj
	 7hf5K2k1JDlwRE0PmflXP/sRVCvYkFWAYZ7Xd1qPYoVSBqUr66JvrX/+TA7LfFHB68WU5
	 p5V13Ogx7D7VdVtbqS0AG3Br6+rDN8fMczo6Dm4dW5JOyaQoHdMsfczzOXLgHa/8lE3YO
	 Q+vhsKReu2d/0hSRVU7mx/qj0TbEC9x9QJEuqtxZ/PUyhkhI2MQffTiEf6P4PLASG5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S2hQzm4X;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5987A606A688
	for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 11:44:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5987A606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S2hQzm4X
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b546061d58so1521577c88.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 03:44:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797939898; x=1798544698; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hUmbMZEd7yKWsxvxf+hfzriZ+P0+yI4NocbeUfxE0Xg=;
        b=S2hQzm4XAUTJWRstM4jJ/CvYM9iYQr63p0gwEHaaiJxi5ElBUNCnkz750bgyWwEKzP
         H5LUPwqo4mxkLbkRKvHUiyffhVthoJf9rKcFrZR0Tj4c5nNa52668MQt9pA+4SOCrpf3
         3qtHweAiHJ8maP6tWM5yWc+GGn0YBifjGuI8IqxyG81zr1bhzYKQdaC8gjBq5/KwL+4s
         BlCYeKrpl3pmmQjwaGzn8upXASEXHYviifiPJQDfVwFFPsig0PMrBLquB1CJ4s4vbFVA
         J+Mb21Ngni6q0aBX1W6a3I1O8VYFXghqSXOWN1DcEc7HV0uyFvvwsSsNery5eMKjMUhj
         Q1Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939898; x=1798544698;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hUmbMZEd7yKWsxvxf+hfzriZ+P0+yI4NocbeUfxE0Xg=;
        b=FvyA52ZcVVeijeWgFA5Z1FO/YxcQu3N9Q7o0I16/5rAdAGx8Xood7lW8jGU9GjOmKj
         VmZZaHwFxhDzydJ/KNAOiOtiCBd5/i7BWXJ2odkn7Hyjju9Ltuh3NYgFupv8nQIBNHzN
         2aFK+Ppod7P9Rf8eUP3F1DoI+vyJHsCVoRw0DGX4hEH3bXzPwKvsTodwL7kuKPyUpfMu
         RBiIctS+yFKC6DSRIQyh/iZnmC4VZRKltBWrZ7CA3B04iYtsZ/H0YgR6Y87UX5KbEVEE
         snjXnsr3UlrMi3Hrda7wrNKLkdIe7j+5b9ahioBVoCbHAIxl4AJ37kv8OKpb2sXlhpEB
         mnEw==
X-Gm-Message-State: AB4q+uEtFBwZZM4yFGTKcoo+P5kz0ikrEnRRFjM0R4Og5hgLWW/NrZru
	E0m+ITi4n9PsvtIttXa7cKPylKzcCV9LLtEZj6G9+N/udCpHVc1u0m70pAQZng==
X-Gm-Gg: AZFdTZdksVkr0d4Y83fGwtpvGmAL7ATxj0MvPetWHGWLSLdwbjKqOIVPexM3MF5BBXy
	lCLvAFRAQdE478HuFtYr5bSV8WsVVBxqkePdGpVwOVvg1pzUP/gbEu19qn7hxoQC6gVlY4rqfa4
	I5oaw03oyQ7WdPmKjRs4kttH+/e30RYG9cTp/r+q1zpl877TS5pTt5iIBROcS7/E0arKehZC+sa
	oyt8+95+XGWFFjwIbMaEMgLpkI/1WaY6+2u2IMhaLzaRsfwLQrHs/hXQWdMZkUctXF0eH76bwP3
	XKI29ezq7/HePgjnIGMJQ/ePeaKT0NMlgfUBdF79QWIXnoeGfW6hOFZD/46Md6LabsVg3neLWn5
	mSgux7N+Vwe9fFMGp3GIGYDP2Kvn07oXpMRNkDe7ZBnzWZGCegNb6yFOXySJTA8EmT5BcrtVumi
	aco/x1BjXDrKr/Ri050fB6GNhazF2NaoB93h3a1Om7ETLv3XXyYVWv9uekzEKltxzXfbK6GKp5f
	2X0IrJszbM5ArSnB1PsMfum2z1XjMFM+qMq9CwHuF/jWMl8tWUac7s+nzuszjKDy8ucGSgNsKjB
	fk429fkI
X-Received: by 2002:a05:701a:cc8b:20b0:1b6:2db5:7882 with SMTP id a92af1059eb24-1c9b74152abmr1638877c88.9.1797939898293;
        Tue, 22 Dec 2026 03:44:58 -0800 (PST)
Received: from [172.17.0.2] ([13.83.166.230])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm31716951c88.15.2026.12.22.03.44.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:44:57 -0800 (PST)
Message-ID: <6b2a62b9.c1436019.35ea36.a8cd@mx.google.com>
Date: Tue, 22 Dec 2026 03:44:57 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0051877176549059156=="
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
To: linux-bluetooth@vger.kernel.org, shawnq1@163.com
Subject: RE: Bluetooth: rfcomm: enforce socket receive memory limit
In-Reply-To: <20261222063018.1681677-1-shawnq1@163.com>
References: <20261222063018.1681677-1-shawnq1@163.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0051877176549059156==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1250953/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.63 seconds
VerifyFixes                   PASS      0.07 seconds
VerifySignedoff               PASS      0.07 seconds
GitLint                       PASS      0.24 seconds
SubjectPrefix                 PASS      0.07 seconds
BuildKernel                   PASS      33.21 seconds
CheckAllWarning               PASS      35.27 seconds
CheckSparse                   PASS      38.53 seconds
BuildKernel32                 PASS      31.69 seconds
CheckKernelLLVM               PASS      34.92 seconds
TestRunnerSetup               PASS      748.28 seconds
TestRunner_rfcomm-tester      PASS      5.55 seconds
IncrementalBuild              PASS      29.17 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
Bluetooth: rfcomm: enforce socket receive memory limit
WARNING: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#85: 
throttles the DLC. A connected peer that keeps sending after flow control is

total: 0 errors, 1 warnings, 0 checks, 14 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15118112.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.




https://github.com/bluez/bluetooth-next/pull/1429

---
Regards,
Linux Bluetooth


--===============0051877176549059156==--
