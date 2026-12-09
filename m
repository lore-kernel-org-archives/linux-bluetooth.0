Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784116;
	b=lejhssjaX9TE++ZaKcYQnqh3hnxpjDjwjc5ad0XfiQy97dwzUcGmCpBsERMEA+HKBC7W
	 jSBEa4Y6GqvJ3aDVg/0OMVomT72Ev3hp5GaCAtvl+O5XqsiB0y/nmWv4RgPi1FbtSIpiJ
	 P/v3YdU7NssxYOodoAIOwUWhudQBYm1fv5lWjoWqA3TkO+nRk5mb82s2APS/QpBkoUOFL
	 +PG0+29D0silZgs/4agktIIgkgNFmaNoX7c+lKuCwqdZQnUbR5DscgiqJE87HLih5SokL
	 3tpYxP/EXcfCsYAM8gruHuf8g6vbJv+wfpazJAMs1BPwEOR5K7Ix9+kdnlxnacpbVGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=ElGY6ofBNZermtnOeMFuWdQGnUwHsO8bjY3MqOyYWYs=;
	b=WclqTeJqNNi3Pa6xosJkPDv+iN5j93+jIGT06UtMebgtsYTywTAIyW9eBiorRf7oe2ll
	 WObyE146XEwjGl/UzsN6+gSSFgIKD5rbJv3p+raNz6/fhb8slWNziklYpJ16uJa46+PuA
	 sz9VEgxcYfUv7D2PkX4OZ5ZjQRSl4jUd1gMqFLRC5vB011xKt4QBAFNiarK7dX+0zLy2i
	 BXZ4oP3oipk/iExCxmS609yHx9E8T9qebySbBt1fIiJRty1kC2rOu+V9DfT8s0dHmvGSr
	 Ny2XYahKeGQSpIaFNnoLl6+Q4XPJPtbgc8kNlpz68LcEft70ZC/6nfzmmx1QQflQ/Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="I/YOLGsk";
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B954606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 02:41:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B954606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I/YOLGsk
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1525052a1so154328a12.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 18:41:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796784115; x=1797388915; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ElGY6ofBNZermtnOeMFuWdQGnUwHsO8bjY3MqOyYWYs=;
        b=I/YOLGsk5Oei7K8D8/bFrnOGQDMhqEvs+/6wkUj8ACKiT2AjJMhddxz603HlL47r4W
         EIPU4CJ2SQbXXCh0AXknat30EAy4YBWn66wPUwwKA+KdrkmPqBKlgJXimF4q41P0IrZR
         CbjeN0qN94dYQilacSj9MP9oMYW1MjDEiX3p5PYY6bdPmDNYqJDs+IBRTtQiZIifuyYF
         URLyOpaYgj7txWx+57wOdiRymP/XLWu09uoX4jTtuEyfL+RHXQ4cF1y6k1C9JKytb6JC
         HLFnh9ujErN1ZRXQdipEvvZdrSg872w1Zp+dwQ9oS11GBuWEbP0nTCT43qwaWcJamdpY
         mzxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796784115; x=1797388915;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ElGY6ofBNZermtnOeMFuWdQGnUwHsO8bjY3MqOyYWYs=;
        b=cXL6OOBaIuF9cqUmZj/u+0ZwpaEWFZBcMvJa45U6gS49Ij+/LGT8/bQtrj/wpRlYtc
         hz73hx9d3juu6VJ7fZamPCrvx1Nj6UUFo+xa/5yAqj8uaqJ68FzT7VcblHhbQxoELujV
         20c1VKfsh9fhMv1BqfBHL9tkJn5MXKLRC4aFrQ0Pobq6RSNxDKniJh1jqSynUj38gucI
         txgbLMAj2fIOhZd7NZ8qxv2haKVyjO3aSK7t5qQ+w9IrANhVKzEv3JCEkI7zLnsPeMbp
         GUplbe+mTc3oZIx76K0CM9nk8KLA0pmzCNJDg3n8UMV/MoVy+IsHRbyyGfI6RZrCmkPB
         ONRA==
X-Gm-Message-State: APuU4Z+ZQWCN3xfctEBqwz1yMkWmsIUHeXMIuZlScNlOOnv8F0oTCdF4
	FAPynG6SmYVXFXlt7DjV/fPycyEeAhmAycdENNLYDBkMh7XbDXdXEPgO11zcgqCU
X-Gm-Gg: AZFdTZfxOXirBuKBcOjMAUjXt7s6bYTMutLhkOnaTL9hGPcXwYzQGOZ/879uFnE63Kj
	ZXu9WjljfPY1eUXGTW6WkLiLpvKafGs0xEsnmm2k0I+DTvBT7jnJ8u9MUsGAliTUj29TZGogxJk
	iljOnl3ISm/10LFkJU2aGLon1mLkhQIgZ82Rdl+AohRzC2Al1ZBCUD5r8HkULUFQrDHaIZIRMn0
	TrZjNQJdRuJFplkkeDoKFGA7HRCRtHlSO+h0gpxXuN3bHtGD9s3+wOMP+/8XAR2uwz5aJNlwG+z
	cUWy2w5aYXp5Yelrd9/ym0qU0gV4kwsLB3QpbGR3Fr7EJKxZ66/FTx6erXCI3tb3hgiS2WmB5Jp
	vovpUyC6RlcKikuG/gP3cyckO9MWtjRjUvdDMV73hJKBCpx4eD1Q6zqZefMrShK8u11LuBINiKV
	aCdZRPOofQjpTGMl6bSJHUDzRZUDapTcKgEULtxMVuky6v1qzjCQTmfyb396D34SPPPR+Oi5GtD
	DgRLi9xFW5Mw+xuWFY0P1qhagHrUzhVsdGCH2royorUNWDNGORyG3jTEddzU34yrVDrZq27mWFu
	RKHIhQ0=
X-Received: by 2002:a05:6a20:439e:b0:3d2:df:1854 with SMTP id adf61e73a8af0-41c572bae9emr1249567637.6.1796784115363;
        Tue, 08 Dec 2026 18:41:55 -0800 (PST)
Received: from [172.17.0.2] ([20.236.34.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474f4casm476591a12.25.2026.12.08.18.41.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:41:54 -0800 (PST)
Message-ID: <6b18bff2.4178b35a.221f56.7e2c@mx.google.com>
Date: Tue, 08 Dec 2026 18:41:54 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6912380159776629942=="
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
To: linux-bluetooth@vger.kernel.org, zhongyuan026@gmail.com
Subject: RE: Bluetooth: hci_sync: Reprogram the public address after every setup
In-Reply-To: <20261208-upstream-bt-public-addr-v1-1-f52caa314682@gmail.com>
References: <20261208-upstream-bt-public-addr-v1-1-f52caa314682@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6912380159776629942==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1236152/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.47 seconds
VerifyFixes                   PASS      0.06 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       FAIL      0.18 seconds
SubjectPrefix                 PASS      0.05 seconds
BuildKernel                   PASS      23.73 seconds
CheckAllWarning               PASS      28.20 seconds
CheckSparse                   PASS      30.74 seconds
BuildKernel32                 PASS      25.89 seconds
CheckKernelLLVM               PASS      24.27 seconds
TestRunnerSetup               PASS      554.57 seconds
TestRunner_l2cap-tester       PASS      15.71 seconds
TestRunner_iso-tester         PASS      11.45 seconds
TestRunner_bnep-tester        PASS      2.83 seconds
TestRunner_mgmt-tester        PASS      84.60 seconds
TestRunner_rfcomm-tester      PASS      4.09 seconds
TestRunner_sco-tester         PASS      5.08 seconds
TestRunner_ioctl-tester       PASS      4.27 seconds
TestRunner_mesh-tester        PASS      4.11 seconds
TestRunner_smp-tester         PASS      4.24 seconds
TestRunner_userchan-tester    PASS      2.91 seconds
TestRunner_6lowpan-tester     PASS      4.02 seconds
IncrementalBuild              PASS      22.24 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
Bluetooth: hci_sync: Reprogram the public address after every setup
WARNING: Non-standard signature: Assisted-by:
#145: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#145: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 0 checks, 15 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15068354.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
Bluetooth: hci_sync: Reprogram the public address after every setup

70: B2 Line has trailing whitespace: "--  "


https://github.com/bluez/bluetooth-next/pull/1321

---
Regards,
Linux Bluetooth


--===============6912380159776629942==--
