Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796260206;
	b=d7UZtRjgGpnoyiPNpReCQtZC9aH04/XaR3wqDeR44q1D+NQNqzCyAG0Wo/DFWrlPVW3m
	 o8q6KCkGX2dEa2LL+8AuOIw8N3I+leroLO4dXyAUeKSjAusf7i8zbMx+6UgMbaQ4t3LWU
	 3wi/ehfWTz03UgL+KPJX41LjAKMuxED4gGOps17DYtPe7ADKrquJTKj4f3c7hzqDwga8h
	 M8KjaR0y0oHUMwkyZN44HUxqNVvyWgdyPUjPAn8/nVcGurdxJRO0vFV3YCJNk81s+q+yE
	 /RuCfJySQq1Z7KIayigoUR0X+FuLWpHUqwVyuTeKXJhitpMzIezTnw/hJB/PVm+6u4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796260206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=e5C8P+PUdUh4lUCJvksi5rfDTZl5VGYpoLwVZO3g+Fs=;
	b=Wu2C6kEowzoLW9T5GH1LfpkwXbHI6v3szl+7E1jY3NGCsL7208Kd08zLhbzgzvnySxJj
	 2H8CHU/XkhyAQ6ZQTAWk4xT8lUOqNeOEZASfjFBKjJZMvk/sJR6xIru7DNiKbE2+LDCEW
	 lRHaGlB6tHIJIbMT58iyZkuI5xa7fsJ7zWEpH9IY7h2mfT1fogtH7j+B6/lHDkMcfYvrZ
	 yj6+IQTisRZ7QcErAUG+9s6Ks/3q4KO/UukH5JdTR5P4/2/u6JHTrGyBZ/gshE9qFg1LY
	 SuPVjOIgwSVbudpe6yjFOM0o/YWObiLY1veL2pPifhubb64xMeeWrwatx6WqGxtijqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w3U6Fvn2;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34283606A32C
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 01:10:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34283606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w3U6Fvn2
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-91f0274f88cso179090276d6.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 17:10:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796260205; x=1796865005; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=e5C8P+PUdUh4lUCJvksi5rfDTZl5VGYpoLwVZO3g+Fs=;
        b=w3U6Fvn2oDYgibhItWr4Hr3ftzMZ+Yxj8YDtoyUtg1kme1ly4peidJz4Y3B+b4vLBS
         Oyi9PLMfe4eRqEBE+LXlJ3qrSBN0EU4WUM0sqAY1DAWv/KziD+e4QDfK+X2s9kNO3+nT
         jYwhpMcz52EDmrgXTSLYioYYox1etPdgMsNLekuFWlhb6GBmMkeutleNQZtRANGHgjMC
         CWol1IAdgIBgGLlwImuEmdwFPvOampfbDxKvUPdIaXzCZMGXnuZOtF0b9Fu9tvqvCJg5
         LpUJGF+pGSqM2VvC6z00HQFIAkXrWz7n/YR3CIwQvC/T1kBA9AfbvruXIReYKP+YuiOi
         YfAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796260205; x=1796865005;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=e5C8P+PUdUh4lUCJvksi5rfDTZl5VGYpoLwVZO3g+Fs=;
        b=hdPYcjVc7HG3stkB2JL/rGqNTn6BbS4iNg2uwxBgmkMpXQj9QlaUEzHUMdVNIrjp+H
         7E+dZAA1VA7+D+zjfxgkiHGMqkna/zbFwtzTsQZoyIpJOwMeKZO+NJaH8c6E+mtF1gI/
         bguNKl3FMa8A1NF0bKbE+SjVFhrNS0s4gZgCcq33QYFDiFDsfsIb/YFaEJo95xjxRXG/
         iQNAKAU8pwvVAKOrQTK1Bevl6eaA0YVPpu5O8K1e9jXN8Tg/KFyyTayOvkAz09Z/ttaS
         fB1o/FLMNgHlOCDy9y0LRVmBJ4ko0DfSwRmWetpMOaOEy3t2CIq8+eRZJQvtY7AfvgfA
         NG+A==
X-Gm-Message-State: APuU4Z8us5iIXMJ3zxKJOB2IlSsYpcnK1czkj7r4xn/P8t9UFU+bGMWl
	Ni4h7sPSHVuDy3H5Kgap7YkaV5vhZY9XySP8h03vbFcHLiDEFqttIjXUFsjUGA==
X-Gm-Gg: AZFdTZf2iK6o5ucm7ENqInu7GTMBn/F/y+iW/se0W/zf/8uirhN60mDSbCEtFLHKzq4
	Olf+1HvKvBy07Z0L4sfhUPhJr/AHUnDVXgszr3htIRqX534BuUA8iukwg6GZOB+KEpJd6AxMrlm
	Ku1NueqXoFdCCdVB8Sdf/3ggsB8IDGTQwiDrURaonLkG8DIL2MBkzwO6zRqN2FR3ANAoBl4TK+b
	OIwQE2tpeDaT2SPRacvv1n8L7Mym0A+VCKN8syHy/QLkEBBTx4A1kSX/QPmtURvNiV/bACJvutx
	WsPPavxHX0MQcnjqNLFrfFuxp00BClcdA+emk7ku1jDJ2ADdJST/36lWRwClMqZs+6veWQDCBtA
	FIH03+gMP36wvdLRqepWz6S/H3EykUtMpGT8X53541XscmNgKWKTTWgCaZexn+r8oEFhztGCzUJ
	R3Rf5vbhj+i25J+SivwvCou7Hfswi2B9sfgCN86SCtgrEl+ymBkj7kV/o5ZwFX16+9UO9UGM6BI
	CzPiMQ8342N1SVrrZAZ0qC4fybSov4gDyQl8lQUtZ3/gTba4BO0/9Zr3+5xSgXk7LrPL6iJy59U
	A1kng71L+Hchl9wYhhn5kB89QXf93k/IzRGE
X-Received: by 2002:a05:6214:4881:b0:91e:9ece:72f3 with SMTP id 6a1803df08f44-92134b434damr795368806d6.37.1796260205040;
        Wed, 02 Dec 2026 17:10:05 -0800 (PST)
Received: from [172.17.0.2] (ec2-100-62-132-232.compute-1.amazonaws.com. [100.62.132.232])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9213515f467sm363123226d6.41.2026.12.02.17.10.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 17:10:04 -0800 (PST)
Message-ID: <6b10c16c.930e51f3.13ef71.c944@mx.google.com>
Date: Wed, 02 Dec 2026 17:10:04 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5976941423097357659=="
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
To: linux-bluetooth@vger.kernel.org, shindeswapnil028@gmail.com
Subject: RE: [bluetooth-next,v2] Bluetooth: btusb: Disable autosuspend and add shutdown reset for RTL8723DE
In-Reply-To: <20261202074300.8745-1-shindeswapnil028@gmail.com>
References: <20261202074300.8745-1-shindeswapnil028@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5976941423097357659==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1229069/

---Test result---

Test Summary:
CheckPatch                    PASS      0.58 seconds
VerifyFixes                   PASS      0.11 seconds
VerifySignedoff               PASS      0.10 seconds
GitLint                       FAIL      0.27 seconds
SubjectPrefix                 PASS      0.10 seconds
BuildKernel                   PASS      20.59 seconds
CheckAllWarning               PASS      23.53 seconds
CheckSparse                   PASS      25.04 seconds
BuildKernel32                 PASS      20.66 seconds
CheckKernelLLVM               PASS      21.00 seconds
TestRunnerSetup               PASS      489.18 seconds
IncrementalBuild              PASS      19.04 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[bluetooth-next,v2] Bluetooth: btusb: Disable autosuspend and add shutdown reset for RTL8723DE

1: T1 Title exceeds max length (94>80): "[bluetooth-next,v2] Bluetooth: btusb: Disable autosuspend and add shutdown reset for RTL8723DE"


https://github.com/bluez/bluetooth-next/pull/1273

---
Regards,
Linux Bluetooth


--===============5976941423097357659==--
