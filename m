Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620487;
	b=VmoONL/6f2bJp2OEHeRajqqKWbV16Vv58xMyJKivPWyaLzqD9ZMcFAr2yLuNmuzUqeNL
	 b4oeEo8HjUIp7ahmm1wHozlLhwrd1P7P97sQ/m9QzgRRnKXzkGD7DQWGT0oujxIfYv8if
	 UOZoCoXTQUxhug/hJHzbY6v0FOXsmcMQ1KmEHjf14FGP2KNcG/RfMKlJn5qGA4YyuMmjl
	 Wc96DJq2Ta9l3/XbnPNwOS5sZC9H+2OUVamxugGVasPye8Rct3oNsxe2ietRqLZW8G8UX
	 m1FylnG9VMNo84Mf18gXXZbuSVE10+obiJZMlucwv9I/a74jGeUKRp27Em1scDog9Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=k///U6VLBkFecmOTqbEuJ/RPZunNV7fKmnPwlJHtdLk=;
	b=nU4uAvT4942gc77nDI0imkUCt6ckD6MSJFBhhh/3/j0Ok1ExK6MrH44xiZezogyGeI4J
	 uWINLEKSeFp5FJrAqLnJ8ibCu9DZpvofxPEGj6Lgj0MplFRMjKItIRe8rcbwlhAPIWeQc
	 81DkcUHLquuyFaNILPt7FGdOntE2ntlaM//vymSnw4rhlfIFKstbUoOGO18zxVw6/6hDb
	 P6uFwGU26//OZJb93EkFfkjX5rbtsE1b/DD0zsmDX5BG6o9CpwqlVLkLSluT5L4+U1R26
	 mOytzpndzvhDMogr5+1ApQ+mF4ZU+Qndfha+QhLZo3iGsK1U0F8Q6ndrtKxii4IsQAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SNIWGr2M;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40179606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 05:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40179606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SNIWGr2M
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4970712c88.1
        for <linux-bluetooth@vger.kernel.org>; Sun, 06 Dec 2026 21:14:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796620486; x=1797225286; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=k///U6VLBkFecmOTqbEuJ/RPZunNV7fKmnPwlJHtdLk=;
        b=SNIWGr2MJhPU4kDxgZsM6v59uSJ7maF8Win8a0ibiuB5BIRoyOp94rHWB7T6rAcXor
         /hmLRC2DhClS4X54p1ycBphBRbbAZCgS8Xbtr62B7NKwRZPkt0TxSEiQlHBZNX2En526
         AY+A3gSeiasLEu9MohSnINpNFCpgFuOM/2d47BdQ9tAneur9cewnwyitiOuiWelpl9DO
         vLxv2EY2V55YBM3E6LaZaSt1D1BBZUpw8tMuxduo2s8h7tvdcD3/mkbKvy7sltk+DctZ
         Zwwh6IYsRVeL/M9HDOSnRhx1Swm88GDvUDhqLGXKtjMbAn30okC+JzbR0mN8H2Iu51W7
         HpAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796620486; x=1797225286;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=k///U6VLBkFecmOTqbEuJ/RPZunNV7fKmnPwlJHtdLk=;
        b=wMmwVdneIS4QiGqKdSYXW0VJkzIHJn80tqqfzvnibFRrY5jxYVZDzYzn4sDEarRK+Z
         yRoX6NPv+p4+Xm4vGZeoIp7KgnswOoMFTE1zUVW1jTDcqNvXM8S2UmLgT7M52tUemP2i
         5Q93QoTLllzyIKgvboVGJcem/mrDY0oawCQoWYo7eoxHduNWfWnvPhLxehEzP4ZnPMU1
         j5T1NNtuz+KtIowkmZIJSL2frg0YyxRmIJnMaDdy4yxMP2FlufSurvUM2lmi5K+6FQpj
         Y3h1R12vyk8cvQFyMJO9RH30KGwfoQ+mFPNdQBgjcx282NpICC7lcJzi4oQ2RbtWbg1A
         5JNg==
X-Gm-Message-State: APuU4Z9rj7zGpH357rZhXwrHI8RDtSdwkP/bBF6t4y4JU2PCS8TB4x4G
	6QmavDc6PU4U67rvuYQJTvldawSPCRP7ihn11QFdw+LiCjoCVJppFvN3l078Ww==
X-Gm-Gg: AZFdTZd64HFak3bnm3iQDCCw86Ziy0l9cEfEYxEM1isLqUCbV0xDesoRTNMll47S2z6
	+DDY4lr1G2avUeB32OgdN9tpdZixZqeWFLuep5RPZRuQGd0osYtqIWx2ZJl/5WujfqXEJjyHE3d
	1z8Rw7C0D/8qi1+tsDZ666FakySiF50MKm4w48/ZDc5ZUYd0LHAvetG1W0GsCOrM6R6NsXzN9ss
	L6U4QMVaqLm5WDBXBitHfZUx7GBvCSVLpCj6upWNx+xrv60zh6310/ZRqMi9AQe5Qj6vHNT+wm+
	OsNkey9kAqV3R2d5FIF3Qucxh3lQpMF2iymFm0jVntLWHqOAo+4GDKOordVrChxAbt3cNQ9P+YZ
	jXesoWj6fxtdI/yxnHoViNeUDN5iIkH8k1iW5UP9KVTCWmg2cQBjUuZtIyU47E6sljXI+rGp/0D
	RffTh1O018weeoe+ZLvK4QOVsDrZqKAJXgJ0WJ0aiOmWgQc/Y4b3Vr2KSDX6VA3uy6kZxA4cUVB
	dKXfNbRxfWo4K/DEqV3ouhWY9cwlLdkMVtf33TDXl44BZIudPKYiAhU1Hgqyg==
X-Received: by 2002:a05:701a:c9d9:10b0:1b5:5fe5:78d1 with SMTP id a92af1059eb24-1b5d70c58dbmr8532725c88.11.1796620486170;
        Sun, 06 Dec 2026 21:14:46 -0800 (PST)
Received: from [172.17.0.2] ([20.171.39.162])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d646217esm28389184c88.11.2026.12.06.21.14.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:14:45 -0800 (PST)
Message-ID: <6b1640c5.f51f0d36.113256.fe08@mx.google.com>
Date: Sun, 06 Dec 2026 21:14:45 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1268554324805023594=="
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
To: linux-bluetooth@vger.kernel.org, chris.lu@mediatek.com
Subject: RE: [RESEND] Bluetooth: btusb: Do not set BROKEN_ENHANCED_SETUP_SYNC_CONN for newer MediaTek chips
In-Reply-To: <20261207020345.22917-2-chris.lu@mediatek.com>
References: <20261207020345.22917-2-chris.lu@mediatek.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1268554324805023594==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1233778/

---Test result---

Test Summary:
CheckPatch                    PASS      0.54 seconds
VerifyFixes                   PASS      0.08 seconds
VerifySignedoff               PASS      0.08 seconds
GitLint                       FAIL      0.23 seconds
SubjectPrefix                 PASS      0.08 seconds
BuildKernel                   PASS      23.68 seconds
CheckAllWarning               PASS      27.09 seconds
CheckSparse                   PASS      29.17 seconds
BuildKernel32                 PASS      24.75 seconds
CheckKernelLLVM               PASS      25.98 seconds
TestRunnerSetup               PASS      560.39 seconds
IncrementalBuild              PASS      23.09 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[RESEND] Bluetooth: btusb: Do not set BROKEN_ENHANCED_SETUP_SYNC_CONN for newer MediaTek chips

1: T1 Title exceeds max length (94>80): "[RESEND] Bluetooth: btusb: Do not set BROKEN_ENHANCED_SETUP_SYNC_CONN for newer MediaTek chips"


https://github.com/bluez/bluetooth-next/pull/1298

---
Regards,
Linux Bluetooth


--===============1268554324805023594==--
