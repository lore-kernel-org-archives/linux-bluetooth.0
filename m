Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798450787;
	b=ue2MpCPsK6gN8fB4NVLu3UNha3rQqtr2MACi2RKbrfqnmEBTiLXK/uUimvhST9Nw3/59
	 4BggAVsRRzYAu+iTySQHKdPCwEgdx/6VWjuMYdv4JzJ26w7htUjTNLCQGc3zaxt3uT31y
	 FZYz1gj7Z1YWgOFM7Kq4Z8j+uAiFrmpYhy5Ihp7GvCOpTNWSDg+7zg6lL3gTMeHZb2voB
	 AYDYC8bKjIem4tZEbKYlPwpv6tF3O2cK7KL3hY5320mt6s7NzMAt4oJO686ZGCaG8++wY
	 PDVlxNzyZBp8ayYAzk5K6LAPc6Zs+NVVwtnEFlE9XS0ECPgY5iaRm7ez6XB3hDkpgLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=kVD5JT0jAIS7uGeZ73Y9reedjWlHH2Ae+qAPW+sy+i4=;
	b=kRBdlF4aDfo3/DMACiz9Z1hGnvljhV8V5ZoXrZDjlQ9JxVEQYv20eJHlEy8YQzp7+3WD
	 +LDlZdRwppcSz73Gly6sISddiMwIvICgiXdxOsJvPfMpElWx+u1xWKox01wi4cpYZy16V
	 Sn9GnHJ/n/hVAzbR1RL9P3+diJaM7G3SxIrz1Wyc40rbdRrhakY+9DfT5lvPnaw0Zcrsh
	 J5kbm8BOCfdgD3U1pVVvKdgbavw1bdhJNqeFOpYVs972sEVWwULTiIHR4+eRUn1eNjE0a
	 mlgcWs/QK2kBNVEzieYd4Ob1LiXVG9Yft4sbyBAmUJcqWhJy2uPMT2s6+q2b5uX6AyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BQt3HT1R;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1289606A31F
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 09:39:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1289606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BQt3HT1R
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-4911df1e196so2682620fac.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 01:39:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798450786; x=1799055586; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kVD5JT0jAIS7uGeZ73Y9reedjWlHH2Ae+qAPW+sy+i4=;
        b=BQt3HT1RwZvBj0mq3Qd6/g1A9XPDGFxAlUpNDViuUP9nOxfhSH2djW5ZvbPQ/OAWX6
         qFwGiEsB5uWvN5jCNomztxMpP7COJOkjjz47pS3qDfk641egtul26vA/NqR4SD1D3pwm
         R5u9NMblrVda+Y6zYaOo6vymCIbJwTA16YBqB0hulXN1rFaC+DnL1RginKq/ZyfDUP6G
         G9CK3z+D+3YkqOhB9sCCTI/gyYbYE3gxSA0hzTpYfMu+upMfotWWWc8dYHN+pCOH9AR7
         oJVZqU+h9XLBYoKIKXZ4OGPnN+G8ZWL6CFCqkOBvZyGxC/Ds0WoFiF5S5E2wxDVu1jjP
         GPzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450786; x=1799055586;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kVD5JT0jAIS7uGeZ73Y9reedjWlHH2Ae+qAPW+sy+i4=;
        b=GK71JKdkMXh17/DNtXOGSf9qA27PU4pXaekPIABNcnVstYXAz7ArQ/uczvyAfN/6zY
         2Vy3BH0qhMzQlfVrGb06/+uUkYPEltEPhth5HUjdjjsF5bczicqDoCKjI5no4PlIcZks
         oWzJQWPOjViXeYnfPG+9tEslnJ+k02CNDZKBbNTr06i307Tiov6lvhorDlSdXXt01ddl
         lrPKR0dDkD5uLWzNZy8mBtbYMr9hq/kL79B3MsSVPgHtqxNNhKNc8gZIVm5sr9KK0QxB
         PaGY1cTvdotBt8A6Lkryf3cfJyCoLW/+itXfDGNKJm2mhf1aLTcw226TYcRNxkHUlUqB
         dKxQ==
X-Gm-Message-State: AB4q+uGUHA/E9RoWoRQz+B6+O22yv2lZNJjsZk5OAIbqzbyxRoZX7tyR
	aoHFvhNz21ku3IkL3+RL581HMiPOjm9ieD9vRGhhHPZKWQi+kkncqMvEEqFmFg==
X-Gm-Gg: AZFdTZfY+5EbpPMCXZhPcaBnfrgbSaccNUcYAE8lwpfAaOBCSV1rP+8OjOJaQ1na2iL
	kZqeFhqu/cGlMwzAjj1TIoGIPMKF/HtGekQs4dt6vziBCGpEzp00jBy/zNZZ7qu8XfDi75wHiHL
	GtEqRqYK5UNnVJiGwGPgs6xdkPRJWbFSis+8hLMq59SblLToS8v+1RgJcI8eAe0zZTSzU62taMF
	A9jnW0IJlqNhzM657WSbV1KeJglKm7F6Z0oggve9byelPlD7zzs+FeiKsm0SLnGnKpmHJKr7b8d
	FgyekBcOJJJT8dkWgje4xV8lP5EfFqj4cMidyGFYMziVcQQjRvyZllzqbrTTESYuT6Aldr/6zs6
	EbEYMNVF0UE/zO9Ysmz1MOR+tRsHFcIgpdqGm1iyWnVLXJTEsWl4Y+QsnoZiF1Rl5UqDA0osXTB
	TeYR1mWzuJEvnPagoyDDA9VU2i+DPhnv4oa6IFXDnvxE/14oX/q5lyCX/Dvdqd4gBMroXXsI+S2
	VxT+Vt3lq3dbGigJqsPYA6tnLHLomfbkweYbeJKj62qgIUIH0vptm2fWSp8b6+2cjGhG2ZTJ6BU
	FdxSVi7ShQ==
X-Received: by 2002:a05:6870:1b18:b0:4a7:2473:8688 with SMTP id 586e51a60fabf-51a715f5198mr16865330fac.5.1798450785718;
        Mon, 28 Dec 2026 01:39:45 -0800 (PST)
Received: from [172.17.0.2] ([64.236.169.102])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5290ea024a9sm5651145fac.13.2026.12.28.01.39.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:39:45 -0800 (PST)
Message-ID: <6b322e61.72ca900e.1ee4e0.0b3e@mx.google.com>
Date: Mon, 28 Dec 2026 01:39:45 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6955877118781635461=="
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
To: linux-bluetooth@vger.kernel.org, rolandschober1968@gmail.com
Subject: RE: Bluetooth: hci_event: Clear HCI_LE_ADV_0 when set 0x00 is gone
In-Reply-To: <20261228075744.257774-1-rolandschober1968@gmail.com>
References: <20261228075744.257774-1-rolandschober1968@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6955877118781635461==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1255132/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.99 seconds
VerifyFixes                   PASS      0.11 seconds
VerifySignedoff               PASS      0.11 seconds
GitLint                       PASS      0.31 seconds
SubjectPrefix                 PASS      0.11 seconds
BuildKernel                   PASS      31.91 seconds
CheckAllWarning               PASS      35.84 seconds
CheckSparse                   WARNING   38.11 seconds
BuildKernel32                 PASS      31.26 seconds
CheckKernelLLVM               PASS      33.16 seconds
TestRunnerSetup               PASS      760.88 seconds
TestRunner_l2cap-tester       PASS      15.53 seconds
TestRunner_iso-tester         PASS      13.32 seconds
TestRunner_bnep-tester        PASS      3.18 seconds
TestRunner_mgmt-tester        PASS      88.97 seconds
TestRunner_rfcomm-tester      PASS      4.54 seconds
TestRunner_sco-tester         PASS      5.64 seconds
TestRunner_ioctl-tester       PASS      4.71 seconds
TestRunner_mesh-tester        PASS      4.50 seconds
TestRunner_smp-tester         PASS      4.39 seconds
TestRunner_userchan-tester    PASS      3.23 seconds
TestRunner_6lowpan-tester     PASS      4.49 seconds
IncrementalBuild              PASS      29.43 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
Bluetooth: hci_event: Clear HCI_LE_ADV_0 when set 0x00 is gone
WARNING: Non-standard signature: Assisted-by:
#142: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#142: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 25 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15129718.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1461

---
Regards,
Linux Bluetooth


--===============6955877118781635461==--
