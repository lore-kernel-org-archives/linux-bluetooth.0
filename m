Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797103938;
	b=B5kSLuxeJSIUzglaVxvoswaikfdIRSjBvrarVdTvkO34zwGqvgSu6ZEjX2SCBhISCoHX
	 gkY2fOJiYVaVvIycKOHrpBYpQNEdOi0VZLDxIkVbgtMB5WV9UAO10tVN+W/aqZlFlXC/8
	 ZN0iR5GEdTHLEu6HM2dR0X2G/V7jFTQNnBumUNdhBONf23HWxqNby2QQ8lPuNJft65XIt
	 a9H+FwMHexc6e698iNDKp8O6Dg/p27uezn4ppyOHlF2/MgJzCiFLO6IfPAoM9Uh7S4hfQ
	 YsPeTg6b/ZVeDEhVnTeevsWQKPTeaOjhoB/5DkITFlFa6thEbIZcehDnDjLQT9DnrhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797103938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=9v7Ins/DFYZ5Dyfr1EU/c33m+k8cq8B+B2v0pAgcLQQ=;
	b=yQdLI2bZopobNFh4ZDg5hN6s9z8YYbd7lEXzwyFsNqfp5+a+E/Qn2RStXfSsu1gMSLhc
	 ilwYrIxESHaBg4G6yL+XqOKTtwaGCQ1g8WBGnPeBr7NE/IoXu/tZVKBFNfkD+SajvqfyV
	 rB4SvqeaLyTGFWaJZj1u9Ecx+teO5qxArYfw4k3RpRkN503TferfxtLgl0vqgW6W7b937
	 a5oyRJFNmP3Uc2pI2oBxnDO/igRthHvCvXv9gfQFc/s2qyg+ce27PcYIXBM1rIQLqpBqM
	 djMoq6l67aSHCO9MN3nAQvoBxcWuzNEnRbuk0bx0+nfXy2Doqbg8U9us03ZhHLlFpoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tcOpTMsv;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE39A606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 19:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE39A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tcOpTMsv
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-84a248254f4so872868a34.0
        for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 11:32:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797103937; x=1797708737; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9v7Ins/DFYZ5Dyfr1EU/c33m+k8cq8B+B2v0pAgcLQQ=;
        b=tcOpTMsvjYDyq5YdV+MmiVSC+iKohriRjmxyMGplNB9XusQyZOB2iSs+qgPkUG1Vbz
         PGzEjAKbfOodFahs/XlXWSny8WnAOC9G0jbMfEPAhCFF5MYXYR9K86nc3zLDtpN/WZgA
         5EPR/nwITr/xyLMQP7c/TKyCJMHsY0nhukOtGa+Ujgz+cEUztkOUYkOGEGZ52utEIsbA
         0c/IxftK7YHRUpPf+lldSfUFbvC4oYl/ujtlPpU7wH4yMw0zRvl7fE1/T+40W5G/mFMU
         BStT1eOJkJ0+IKG7b0qkwnoQ348krHxT8rMirOSImFZH1y+OhMsjVldBH1jIdHzBlr2i
         7RhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797103937; x=1797708737;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9v7Ins/DFYZ5Dyfr1EU/c33m+k8cq8B+B2v0pAgcLQQ=;
        b=inLZRCaoxKblaLWEEL2HvwjspgZRtlMzi3AzZYdVtISLW6zhfDpQGvu0asKX0YEXVY
         c2E6H1eX7axqax7P7qCVtR2ur1cP8jzpiYAgWQ04TbvzXpQZiOso7qupBIScM77EQQur
         9uSSemsvKvDaBUAAZ6rUEuWzH878GlxUJ/9V6HUlw7fVF+jn+XpAQCWC63prUgGKLlsi
         V1KPBjhiqxj9D9Sopt8+X1K8czuS3cgfaKCvDAVRFoEImFlGYdwax3iMI5X8cpJQA7qt
         9XQgg3laiL0yfunQehTJKAf91n8gRfyt+gzvlKsnt7WsS21ay4vvz3+wSeyd1loeZGeI
         4NTQ==
X-Gm-Message-State: APuU4Z+uXOAGKysddFnFtvJ/75mQRE1zQQRHGeSm8xjGdIHT1LWUSU7a
	ouvaDsejJqZ93yZgFGKfDesw9+6Ek8to+oTugM9GvJbH4s+SLKudYzt2b9eLtw==
X-Gm-Gg: AZFdTZenuIrTArsb9aErWuXna2smK4REK+DB+UBrTpjsqeTXr9TvWRD1jLrJXPp3VzC
	X+tubow7EMrZ5Wmh18cMWi2GpVyA0AvsuFQHVO5Brv0Rchk/g7JxYwxlfNA2TuhMr9CNIbQx0cT
	bmIEXne8l6DiJlkFE6sXEOGgeYwP+SH1pYSSFC4ONWB/vce3kuOQ6q3RN6UGNf5XwP+fNuuIPdS
	UGLxo5KuhlSSD3kk6ZKqLGznXW9rP35sN/2mqtZIEE4o1AwEsa8YLIevg7S3UAHzi8fmD0ACTAl
	G30wP5fOJTpgxo+akTRAegKTcmIOiBTI38IdkyOf4hbDga4seqzE4DGj2s5iLskR5skxH4bExJZ
	7OWKU0lFDaFom1Vd1KopBoAmW/Kg8dPVhZErb7D+9GKWrsd1UgSnunUEOnr2QmtR0BI3/CE5cha
	uQyXoMm06UMkIruEnFLZtD4ldNOOc/Cd2gCQmHkPWdBTR7WSLENMNWLrSJ6txXGMNYxNpgQ77UV
	Gqa2IBWGtVbAcVJnMqim31+PaHH/0CYi3g/sEYDGO14tqcQhzG39Tm1v0A4yCZjoA==
X-Received: by 2002:a05:6808:220e:b0:57f:8573:1d96 with SMTP id 5614622812f47-57fe9f22a36mr3291618b6e.17.1797103936810;
        Sat, 12 Dec 2026 11:32:16 -0800 (PST)
Received: from [172.17.0.2] ([172.202.118.177])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe6e2dce3sm2000662b6e.2.2026.12.12.11.32.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 11:32:16 -0800 (PST)
Message-ID: <6b1da140.e40e7ce8.21c0ec.a6ab@mx.google.com>
Date: Sat, 12 Dec 2026 11:32:16 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5146901443230555833=="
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
To: linux-bluetooth@vger.kernel.org, cochcoder@proton.me
Subject: RE: Bluetooth: LE connection event hints and temporary interval preferences
In-Reply-To: <20261212060727.195676-2-cochcoder@proton.me>
References: <20261212060727.195676-2-cochcoder@proton.me>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5146901443230555833==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1240770/

---Test result---

Test Summary:
CheckPatch                    PASS      2.61 seconds
VerifyFixes                   PASS      0.09 seconds
VerifySignedoff               PASS      0.09 seconds
GitLint                       PASS      0.49 seconds
SubjectPrefix                 PASS      0.18 seconds
BuildKernel                   PASS      19.81 seconds
CheckAllWarning               PASS      22.80 seconds
CheckSparse                   WARNING   24.91 seconds
BuildKernel32                 PASS      19.63 seconds
CheckKernelLLVM               PASS      21.23 seconds
TestRunnerSetup               PASS      457.64 seconds
TestRunner_l2cap-tester       PASS      15.52 seconds
TestRunner_iso-tester         PASS      14.71 seconds
TestRunner_bnep-tester        PASS      2.80 seconds
TestRunner_mgmt-tester        PASS      83.56 seconds
TestRunner_rfcomm-tester      PASS      4.08 seconds
TestRunner_sco-tester         PASS      4.99 seconds
TestRunner_ioctl-tester       PASS      4.15 seconds
TestRunner_mesh-tester        PASS      4.08 seconds
TestRunner_smp-tester         PASS      3.99 seconds
TestRunner_userchan-tester    PASS      2.86 seconds
TestRunner_6lowpan-tester     PASS      4.00 seconds
IncrementalBuild              PASS      30.19 seconds

Details
##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1357

---
Regards,
Linux Bluetooth


--===============5146901443230555833==--
