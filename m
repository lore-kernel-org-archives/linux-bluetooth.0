Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735593;
	b=jgqavE3m5hk/8nHJoait2oOw/siDsMz/5PFaZTei+aRy08XVCBZvo3nVKkJiRpFIFjzh
	 lDUYt9AlqHMVjKfCevJY9Hdot8ulQFHAN+F1cVTp+biw0ZMLjD6mesLMeLcdi/85VMar+
	 GBn5phUHzUL8md8XmEQPYFZ1s/vh2V5vTOSP3piW/y9GTyObkM9cLSbkznv9zRSHnIsbd
	 lOpPtW7cUD6/FK6XQiY4OR25fk0I8zRWrnO9OY4CxjJTLFBbX2/WO0fNUsHGU2D9OxUdm
	 Df3VJMDcB5rwj9iMX9AOSxqHmxWf774c0qOAkVJeXjD+FqCeDJkoGLgiEuiRMxYfeig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=3sOYYod0Sr0EOvn+O8g//eEEVpBKofCimtnJoXfqoOo=;
	b=kLjlrMzKu6FQn/Z0MqXMQr8uA1k6ksl5OTMkKXzcR0/Ujz25VxhINjd1MvP8J6gMPku/
	 /+Cc993rf7+7AHofp1QkQ8DoICx/hc+fn7+xeWt3kp6NfQVmfzLCTO2Djjf9tq0foG0Zg
	 eun6pzEDQwR8RgUaoAlLnhWFp0Atw00KN5wCsyzb0urU6zi6wnWc22aWz9zUvHMVS5LPf
	 NPKLxjrvTKRshNVVMM2pOmcKzM+oO243Z6ZvblBhNxkGWBBAuaM631UJr3ubfAtc9XKTS
	 JlelhhKDbJELMhQ/W1gnILDIPOSuJABEBfMPT4Srg8mtfGR3RGht9LVMFP5qzwOGQTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hzP2yUiQ;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A5D0606A31A
	for <linux-bluetooth@vger.kernel.org>; Sun, 20 Dec 2026 02:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A5D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hzP2yUiQ
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-866259bd6eeso2111816a34.0
        for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 18:59:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797735591; x=1798340391; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3sOYYod0Sr0EOvn+O8g//eEEVpBKofCimtnJoXfqoOo=;
        b=hzP2yUiQmuZ+DkAMyig/wi8L/j9fOxppTeU3CFm8OGFhQkDQ6fPgPgTCXUFzwfT6cr
         C5niaHoPakaPh+hxvsTOas75vSqD/904ykiqS0HYOP86wgYMTrn0JM4CJERZkqvLZExF
         tZfOv2UMqmqASIHfaAlElDfaeAZ1efIzhPKP9pkBiiOuVFutoSBKs7PbE3OIseUJU9tD
         u3zTGE2S2m+IvTA7gz7MrB1G6GCSDnKRXaGci8kWPYlc6UWDuA1+B1lPqg/TcAxGTFSE
         g+bLvBnpmSMHhtb/monaxaOLLqxhEjAtCaHZDl6L4mHcELn5WM9L+LQsTtrIHAK5tDyo
         kt6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797735591; x=1798340391;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3sOYYod0Sr0EOvn+O8g//eEEVpBKofCimtnJoXfqoOo=;
        b=sTzuOhOC5Rmv1SfUAkQ4k2utN5fF2l7LDWpJpuqL+j/4xUAqbYGOr7mA7wLLAq8M0C
         PYRl4bGU0vMA3LVhoZkU2ECiVAiHLcwgqGwSK1XZhjOr+knqUMmcPS2CLVVODIaKQNfK
         G8NG6gpl5trCfQh1h2AV3aWKSaugyFhg45LQtbk190SGQmUr8hMl0TC6/PMzptgvwc0I
         d/mlllczo01WYew0yRItln+LEftxa6knpq7NgfEfGHu4+Nf2rrGYOw2Pj7a28+FZOW/X
         vWye7FAl96wvY77pzj8j0LzjVXVdXqNxB0nYp6DrgPzNZr1JV7GvcFz3+sQcQu/RUOoO
         JUdg==
X-Gm-Message-State: AB4q+uGmJ8Ik9q7N+T6Eo9ukJKjE0H0c3iS0un5ZKrd2FT9bYlBETQ9M
	BzEs68t4mh//LFcD8knFownks9/oPo+yO5qn5mDtqxcZK4v+N45/Bdo2Degaig==
X-Gm-Gg: AZFdTZdt/ahgDJ3gnwdWTJEY2T3UwV4kDxxIB7e/ouILgIdNoZP7C96GGGaiBd19XdX
	fnwVwwrBYJMk1YL92C6TSyW/LTk6pbHd8g51zYZaPIOIBqUi6xNju7bWbnhk9G2yiM+Tt06Ffn+
	04GJUPmbFFXw6wqjLkCrpwy2+bKOlYeuneidRvRZYc7q7Ip4chz/NZ47FZPt5rD5P5COtID7XRK
	9pA4h7dU3b7VIOtGpC/x9CwOx33Qq9c5TN2WubPY6lDwww39LF9Ix8Go9ov+FkwCbP93mOGBzrj
	Wj/+4pIYwf6g5pr605tBj8bWTSXoSO+o5NQoF0VpoCQcLdSqp+0mRCXLLJCa3XLWNZwTZNcwi4O
	dQxPxXl9vcaNsDoCi2X98QiSJA7UODvEg/An+/hVvGcW8eYkY4nVFY6OkvY46j+JtzC/LJ+ecSu
	xRHUl5qcCQvkCkp96l+zt0wdtAwiFTwrbW/8eidY/V5M9HWwM66p5W7eLT5PKmLZfvDncp5rX4R
	7pHvJV4gUqsKM2u9NauWDf6vNGkkHzF//nShQJM2yJGjWY2+a/+drnABDAdmPFDGZwJ9KgqN35h
	5MaIyLQ=
X-Received: by 2002:a05:6830:4c02:b0:817:bb8:cb7d with SMTP id 46e09a7af769-8664ba93768mr2878347a34.18.1797735591438;
        Sat, 19 Dec 2026 18:59:51 -0800 (PST)
Received: from [172.17.0.2] ([52.173.11.65])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665d8b26ccsm296588a34.7.2026.12.19.18.59.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:59:51 -0800 (PST)
Message-ID: <6b2744a7.cb248b5d.2336df.4525@mx.google.com>
Date: Sat, 19 Dec 2026 18:59:51 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7442992139597261188=="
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
Subject: RE: Live LE interval requests and MT7922 PHY selection
In-Reply-To: <20261220003017.853093-2-cochcoder@proton.me>
References: <20261220003017.853093-2-cochcoder@proton.me>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7442992139597261188==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1249139/

---Test result---

Test Summary:
CheckPatch                    PASS      9.36 seconds
VerifyFixes                   PASS      4.66 seconds
VerifySignedoff               PASS      2.81 seconds
GitLint                       PASS      9.14 seconds
SubjectPrefix                 PASS      1.06 seconds
BuildKernel                   PASS      19.37 seconds
CheckAllWarning               PASS      24.83 seconds
CheckSparse                   WARNING   32.20 seconds
BuildKernel32                 PASS      23.38 seconds
CheckKernelLLVM               PASS      24.57 seconds
TestRunnerSetup               PASS      452.78 seconds
TestRunner_l2cap-tester       PASS      21.54 seconds
TestRunner_iso-tester         PASS      14.14 seconds
TestRunner_bnep-tester        PASS      5.24 seconds
TestRunner_mgmt-tester        PASS      83.09 seconds
TestRunner_rfcomm-tester      PASS      5.31 seconds
TestRunner_sco-tester         PASS      6.28 seconds
TestRunner_ioctl-tester       PASS      4.43 seconds
TestRunner_mesh-tester        PASS      4.59 seconds
TestRunner_smp-tester         PASS      4.35 seconds
TestRunner_userchan-tester    PASS      3.83 seconds
TestRunner_6lowpan-tester     PASS      4.33 seconds
IncrementalBuild              PASS      32.94 seconds

Details
##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1424

---
Regards,
Linux Bluetooth


--===============7442992139597261188==--
