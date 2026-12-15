Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324189;
	b=R8HzfAmpYIOxqgtLL51dJEZklOKe/LRmhdzldCmtTtDieUtCiwNg/cjOOXEv7xuxXOio
	 byYN4Kq9VZmDQFYeOuM0dWzyUSk2L7un5RaitXnxfAQS492SHehnXsG+h5J6bYmeGGG8o
	 dZDBkP8HiBS7IP/HmndEVLGOqKadB0dTGJ1FuJFW0VAVo8IdGCTvQxI2lfm8TPx77Z5+Z
	 wH3oRLz0aDiDxLXqfcdr6lLP7F3OMTt3fZycOoimwgSSyDX8rVg8tPA7+XZSOC7yVgldv
	 VqzhAEb0aBogFQyRkyAtfmos1BvLv5m3S+rWmzZkiJ5Wu06JBHfdeFExKNL0zVSRs7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=DK4MZrKkyz+An/jkG4YNS0tIc0ryEi1OGHPprIJ+niY=;
	b=r9PlGT9SKnlpjpnMyn6FFeiqPa3GXnPAFpBv8iPXbHFboVcOUeX5SOCt62eP+YxEsZD6
	 9MN0T4vziBNAEMjr3Nslffo/pUtMB4RpJumBkHEvz56XW3wEq/ux4MCIGyFdiNesNtk6R
	 QoluuzlPBoGGliqmQaW3M31mSOs6AQg+jm7Ak3alL2QHUPfmu7LoRuwun9DF+0xSIXVMe
	 RV7ZK/ffGTYt0bbMtAZjObD+bdtB9KXct+i9TWKXztNTZ+RVpldLEGe0WM784Xz2m6bS9
	 07DY0fJdzd2RiX5FBUZzcchgNgX9dRNaWMJaJM3ttDUmUJeWQmF/MCuey6ECUUDRu8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rv5c1uqT;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C8BA606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 08:43:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C8BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rv5c1uqT
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso542945b3a.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 00:43:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324189; x=1797928989; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DK4MZrKkyz+An/jkG4YNS0tIc0ryEi1OGHPprIJ+niY=;
        b=Rv5c1uqTlaa90hYEQB9YqnoBbc1O09HNd6xCAmXXZkFO34xpXAPiwkKd9xQqKNhdCj
         5Dx1bfKMfIBVk+daX7k5nekxXYUl1yOW3mrIpjwyn501fDMXXaewqxjVv2QZOk8P+3ve
         1O0kalLRqazdYvgVt3UQyMxEpXrugL913yOgXRVMG8QtMhB+Vj/KtnrTnv/DxKCWvO8o
         z5ggy9vo38o6YpxYJTrjfRRjfKHavQWLnPszpKsWq7ULZhYgtuJGPANp30M0utvgoOQA
         mJvgGtkwqyzCl0ctqPQryegNg7ILdR8DWrpCBaAoQygqjFH+qzdIUZtb8oiPrSpu7tA5
         ZwOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324189; x=1797928989;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DK4MZrKkyz+An/jkG4YNS0tIc0ryEi1OGHPprIJ+niY=;
        b=x/VFjoiP7+7Qm7WtukNDy1cyAup9+UqMdoYMe3qDIN5hpKOrY0HZt6uL7BGBOkJV1B
         WUpfhGDkx6sqzm1ksoI41fHAnfQSuY5Ni09BwRDTwJnPshwgfOPxYAagSGYyLE/FpA0d
         EGS2jn4fiG3ePModLyFez2SwWZ73XPX3j9vtQ0xsn9XNpejmxpKNxTTXrSvR9XQH97Zk
         jDvYVyl01DECKmHVLV1I937TJpH9pSYfa4UwOOftQEHWndelfSS2s+YHcFu625PGcCCB
         PD6JjuD846MasYljerQ6RPQbEWDX61+TJ5Ddxq6flFgMsGmEDVYwvQgAUgQgrlED0Qhm
         qsuQ==
X-Gm-Message-State: AB4q+uFbOyfWLvcIIoJtOEc7XdNVIvdnOfB4bT1JBGEM5NExOXjKdgMh
	+fb0brV2UpFeKNgU3NE+gd2qoVCRvv9swtNGLTrVaan5zVGMuC8vA3moLRD2Mg==
X-Gm-Gg: AZFdTZcG0KxRiNBFZbmIqRHN8o0VsbutCJf8Eta+4mSNn619wLMoeZ8nIgVNhaq0yn2
	0nxJ3krF+qsxCZ//bK8olQQJAmlF85xVn8i9AkNO4oz6JL2J99WmQRrkxsfMwm96OAmkjto0yHd
	tE4jUUxqALXuCjFhAwgZP3tigfSdQabM2imU2DV/5jeNFtr7ZmbQxxMfDrKaDy/F3oogngRFF/f
	GedUx8bzu874M6kyONKNUfrPYk9oruNjYnDfliU7p59UTZzPA86h8WhpvcqgayAzq5uvC47ve8Z
	GhfpVjEnQ6cnYXD/dSEcjkF47eC//RmnwUpa3EVhcrhEuDpPSt/RG82q4Yp6nVkPrHA3t++ARww
	jXqYjsEN30rid6SdMP+cyri30yoCDEdmLe84Ukn2d1A357lzDP7iesq+yF5jTLXXcpKQCI4sgUn
	b/UTurDrm0BOCjOOAY50AAwvMrE+tbIwFrFjcw73gr5b6vF+sq6hja+kHp27yLRSeQlQAvTs347
	cDUfT7SKF1bM/9XOWXFAwRToCxAXQeUjw1u9MbgRn9Z1muAQXg0MQzJYcjeKS/lu/WsSt2JvIum
	LVaaN3HXG3Tz1YG9Issl2iWyUUUm56FrNcxXsjN3
X-Received: by 2002:a17:90b:2f8b:b0:3a0:e568:ed63 with SMTP id 98e67ed59e1d1-3b931c9cad5mr873046a91.8.1797324188441;
        Tue, 15 Dec 2026 00:43:08 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-136.us-west-2.compute.amazonaws.com. [3.42.157.136])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm2515569a91.5.2026.12.15.00.43.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:43:08 -0800 (PST)
Message-ID: <6b20fd9c.cc3d7490.11acf2.3e99@mx.google.com>
Date: Tue, 15 Dec 2026 00:43:08 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8668493009443272328=="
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
To: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com
Subject: RE: [v21,1/4] Bluetooth: hci_sync: Wait for RX submissions on failed open
In-Reply-To: <20261214212231.1399584-1-luiz.dentz@gmail.com>
References: <20261214212231.1399584-1-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8668493009443272328==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1243471/

---Test result---

Test Summary:
CheckPatch                    PASS      3.23 seconds
VerifyFixes                   PASS      0.05 seconds
VerifySignedoff               PASS      0.05 seconds
GitLint                       PASS      0.60 seconds
SubjectPrefix                 PASS      0.16 seconds
BuildKernel                   PASS      20.66 seconds
CheckAllWarning               PASS      23.75 seconds
CheckSparse                   PASS      25.15 seconds
BuildKernel32                 PASS      20.50 seconds
CheckKernelLLVM               PASS      21.04 seconds
TestRunnerSetup               PASS      487.26 seconds
TestRunner_l2cap-tester       PASS      14.40 seconds
TestRunner_iso-tester         PASS      11.75 seconds
TestRunner_bnep-tester        PASS      3.11 seconds
TestRunner_mgmt-tester        PASS      84.94 seconds
TestRunner_rfcomm-tester      PASS      4.39 seconds
TestRunner_sco-tester         PASS      5.40 seconds
TestRunner_ioctl-tester       PASS      4.46 seconds
TestRunner_mesh-tester        PASS      4.39 seconds
TestRunner_smp-tester         PASS      4.27 seconds
TestRunner_userchan-tester    PASS      3.16 seconds
TestRunner_6lowpan-tester     PASS      4.32 seconds
IncrementalBuild              PASS      22.02 seconds



https://github.com/bluez/bluetooth-next/pull/1378

---
Regards,
Linux Bluetooth


--===============8668493009443272328==--
