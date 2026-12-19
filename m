Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797669070;
	b=4j4T+UXxEQs6/hMQttyCLiPajr5o3OJzS7PA3p4wFMbCddoSZej09fIMmkhBQfbdHLn/
	 N7mNBSzOg1G6DfMCH9RG3Vs6KU7uzeWOmxkRKRftMQwQLVaNDqpoMD/M0qU8lDkT4j0W2
	 OZHzjuFQN51qMPYhC6p9nnKb2KJkvj7Zj51iHSAI8WJt6AzWrYdqHUByZl4Q19DwEhgEt
	 x902HJboRUf19hulFUEQLUnswMdagI5/ri4wUpuB4XfcN4EUlbDMabbT7Pao8js5YsovB
	 HvUAVYq40H301Lmg3eVgQdA44oOmXi6eXsTUPwV73BpD+Du8BHXe09BB+BW0LItW/EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797669070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=tCFLtk7yrF1xpbwajnfH3KzqSNxYfN1we7KAr0aZ5EE=;
	b=CCOXmFIo96cZBKx+JgoWotxHOzrQ043OnEzNgOHSJj+xLWt4nB76cXzlMvx4SwBfeBNb
	 upKWmomHG6b621tQfcsfuSq5agwYYNlzPV+zBLZI1jIVKExOla8rTtgYr3Mq01GsJlNee
	 EVrcMkvdhKjhUaWb/UpbHj+lMcGalT45K6L/vpVqzGgslFdAFhxqyTl3bZR7gFZCXT11Q
	 wsNhpYfkqcavGnjvtWE7I/bFlntCjABqQ8QqgRB/B/0xZ2pReiBtDft01OjHs/tia5Q7L
	 lH/4xwxk0nTiX3b3+a/XlDaSnGZ/qnD4zt+OCTuodcnvHjPEcOXgXbT1B3uJE7WU8ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C8HP7pP8;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A46606A32F
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 08:31:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0A46606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C8HP7pP8
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1b6a65227so1347181a12.1
        for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 00:31:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797669069; x=1798273869; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tCFLtk7yrF1xpbwajnfH3KzqSNxYfN1we7KAr0aZ5EE=;
        b=C8HP7pP8xVb5Y06f3plMfLxOG/5NT+4TXRVC57MrdrK4qBsLuOVPrakpiTSsDHbbZz
         dU45Vw7R3KEWWFTX6nYM1V/FN0cJoedZhIMShBGx6IGkxPn2awOmYXVfj+gvZwR5bwVy
         hRpf+1r5zTmvVSvT8kW979FAzmaB8YAipR3vATUHuX7nJCCfztlK3zGELfsPKTA0zOTH
         vOvxK8hWd58xo5x0QWPYUir3ykYBMUUTKNV3gVWIEb4JFFr5W0Qm1ugVjFAJ4EEYN7r5
         LMLAaJ2062Z0jkOZHmDz01ZvuUlCOWQcwFw6va52lVTSWcWHS3Mwp5nUjsa0ystwYjUk
         s6ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797669069; x=1798273869;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tCFLtk7yrF1xpbwajnfH3KzqSNxYfN1we7KAr0aZ5EE=;
        b=ZimQNW+k0lhkC1AU/FJFTXEDrdgmnvYKGFwoYk5M+AfCSbOH3D7aFRbwnEOB9GIB6p
         ayzFyazleIXp9jp8S3bMW8r2Agu3CxUiDghb2KQc0/gLgWYALyqH2ZfRWME44RlVa7dH
         k27uykIIDYY9fE7feA20H24wHARpM78SrP9kAGmDGyLzce9K7qgLutQF7UHjY25N317V
         HLKgRcLwVrZeBQp1CX87aGgM0KBjriCEAJHNGmdH2PIeVu3EDTMuxGrTfwzW+/CFF2i0
         S8jmws4omIUnvlMlzMKIRVWg6xwB43LTh2HWe1M/IqowLtnsg+VWGxblni6F0T8LLihu
         gUEw==
X-Gm-Message-State: AB4q+uEg2uLMmuMvjK8/LYGAcxvxZykJ6AtLuFy/k/65tex6pQv1LDOW
	DdDedGutnQo20cUyV9khAD0uC/GtonPMk7cCZLMlmDUTWqK5Re32Bgw9LuHjsafU
X-Gm-Gg: AZFdTZeRSGpr2IpLGGIVmn0PCG8L+VzS0+avX+6sIOfyoYyoRo+VhNrMzWraMjXJHqf
	xp5uESHwUwhT9PZJ3FYjEYiP4PTAL2YN37D3csWyMOF0g7sZCFJaL0TVr+P3Qs2GvrhNv5M7S0Y
	sPA72TC6sX8pSFUptx2Vrkj0YAa2kCIGrYcXkjj3mIuRR7xj2jyih0tS4QBaxmkT5JsL7FvDwKH
	mLv4/nbUJMKIXTqZCeJD+Ae7stiJ/mKyUUFC5jRC/bDUuEUswEk2kP/Dpc2XiwoZVSyje+FbYDO
	xVA+bc7vY53OiSMWvKq7sUFYb7fHai4iqHH8GNMHWd5YVC8ilLMAPiXz0EMdz3WGkznqnjkWeji
	mqMQVRy484jv2/ONsf53K7DdpfsPZUiU+PNkUx4zI0QpA9sREqc5b8KLbE0GdhKGvGHHVVSfWjm
	Xp6uDicfJQNGJZucfzQTJ7+FTyqWx8l6PJBsZFD+6uDvIOPSbqhcBzSNf0+6JQsQJuOjha5t5Ml
	Lg15WdsAsm3GRJvDfO1+6GZM7EPhkbqpb53F0ySW8eyExi8J2tuNRFrUibAB04HSqrFKk7gb2zN
	12h1pPk5/UNpUYCBhT3gGOZn5l2+oGuZNfswIERMdm9bLXDu3XnuDlYgIYRl/Q==
X-Received: by 2002:a17:90b:4c10:b0:3b9:48ed:e89b with SMTP id 98e67ed59e1d1-3b9b3a97daemr1017368a91.19.1797669068877;
        Sat, 19 Dec 2026 00:31:08 -0800 (PST)
Received: from [172.17.0.2] (ec2-52-40-23-199.us-west-2.compute.amazonaws.com. [52.40.23.199])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b5f6cfsm2968543a91.17.2026.12.19.00.31.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 00:31:08 -0800 (PST)
Message-ID: <6b2640cc.afcb292d.15ee28.13e4@mx.google.com>
Date: Sat, 19 Dec 2026 00:31:08 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2911637883888921492=="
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
To: linux-bluetooth@vger.kernel.org, kernel@lvkasz.us
Subject: RE: [v2] Bluetooth: hci_sync: skip LE Set Default PHY if only 1M is supported
In-Reply-To: <20261219-bt-phy-fix-v2-1-20db968bfe01@lvkasz.us>
References: <20261219-bt-phy-fix-v2-1-20db968bfe01@lvkasz.us>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2911637883888921492==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1248629/

---Test result---

Test Summary:
CheckPatch                    PASS      21.64 seconds
VerifyFixes                   PASS      10.28 seconds
VerifySignedoff               PASS      8.94 seconds
GitLint                       FAIL      16.49 seconds
SubjectPrefix                 PASS      3.68 seconds
BuildKernel                   PASS      20.04 seconds
CheckAllWarning               PASS      23.49 seconds
CheckSparse                   PASS      24.63 seconds
BuildKernel32                 PASS      20.82 seconds
CheckKernelLLVM               PASS      29.85 seconds
TestRunnerSetup               PASS      478.88 seconds
TestRunner_l2cap-tester       PASS      14.92 seconds
TestRunner_iso-tester         PASS      11.60 seconds
TestRunner_bnep-tester        PASS      3.12 seconds
TestRunner_mgmt-tester        PASS      84.41 seconds
TestRunner_rfcomm-tester      PASS      4.62 seconds
TestRunner_sco-tester         PASS      7.44 seconds
TestRunner_ioctl-tester       PASS      8.08 seconds
TestRunner_mesh-tester        PASS      9.35 seconds
TestRunner_smp-tester         PASS      11.04 seconds
TestRunner_userchan-tester    PASS      9.35 seconds
TestRunner_6lowpan-tester     PASS      8.00 seconds
IncrementalBuild              PASS      30.83 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[v2] Bluetooth: hci_sync: skip LE Set Default PHY if only 1M is supported

51: B2 Line has trailing whitespace: "--  "


https://github.com/bluez/bluetooth-next/pull/1417

---
Regards,
Linux Bluetooth


--===============2911637883888921492==--
