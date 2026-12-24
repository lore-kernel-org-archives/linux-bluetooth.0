Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101397;
	b=YqP6dRItClS7eUzio75qm2pYtTal/YZxgawvKpJIxEi6wIbZhPRAiL3362/9gtGDaw6Z
	 lwjZah0Kfqs1S1gQiTamK308uSbjoNNol/ky/959k+cM5xJaSaYY9VpHI4CYEdFTDASUF
	 J2v0tfu6vaA+PWHhOBzsjkGON4vGC+G1Oc28wWpApoK+/jRwLL9i/ofWJwk8sAIRqM6tt
	 nsTWADxxBolT0KPzNZ0zNRefAsVOdAPvVrflKowlhRnHdQAmF64Gza0VyiLmHqL2W9GaN
	 eQteC6M6fZiNkwQitrwOOd8bvmy/tLO1iGf7QomeIS2iLPfd7xxgUx7/EBZkpAxZiYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=4NZACgNj0XGTSfn7RN2JWAox9gGLvs8E8v2TR2iAWx0=;
	b=mBk1WGlAtxwOzYu1x8fU/8l2Tv6mUBPhA9wr1Id42qKqujScuqYQx3/fcFDTTLQuqGk1
	 WOtYjAfP2AgnRofYt5WI6bh1nr44Icjogo/2aWcZ//KZnMgbFRiXjrGgK5ggJzQielN8P
	 tnkz7A3Js81XjsMRViCVUzmENO1p2kxX9dSYdHNFamYcaTJLq96YkLfXptiFUJKBAL5vn
	 m27IARv+brHr67xCOswulAtyvWM5TovTSb7lWt8vyMWmK1/GDnl1z3IuD/2GgrhsZy9jo
	 0sV20ChOJoK/CIKAMVnLyhnvcR2ipzrllJH1tItI3tlXWVdE3Ml1uwcrGOfbMqJY2gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TTCHnZkH;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C7FD606A31F
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 08:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C7FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TTCHnZkH
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8654be80da9so1782561a34.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 00:36:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798101396; x=1798706196; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4NZACgNj0XGTSfn7RN2JWAox9gGLvs8E8v2TR2iAWx0=;
        b=TTCHnZkH4BCLZxLCNOdZinTLXfATugQ3iOwNAGLhuaHdE9YRgHAsS5xuYQsjwwcE20
         DSc4bzj1JlFCB0fdkbi1xOXM1oIzsaX3ZIPz+FQuIxPaNq2w01BDJ0vYqpMy5W3EtjBZ
         VOwRMley+tneT8HqBIDsmvBDe/MCurLe/9hhBz18dE+OVVkl3TqMIFuw6edK86Cl6M6B
         DbH4BzTVeOaLd2XdQ3YaFa6FQNleDxwK7nSkGGDKcABFI27qIgjOpXQMgZjs0vmj5yUK
         ETd2wu3zf0iOn0za2l4x36VAxUvoxeS8Ipj5lsviebjgS1eem3w/3Yph0b668uF5Ilyr
         RA7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101396; x=1798706196;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4NZACgNj0XGTSfn7RN2JWAox9gGLvs8E8v2TR2iAWx0=;
        b=JXokvW85V28vtaAZZetvRjdoP9zuT9Q/bctc3fzfWS9vY2UudQwSULTAjB8Z144mOf
         U+NiKRh/Iv8rIOa9sf7P/BgmPC0oBJ0HyVVG+n35QisdGKLIzW1U378gD/Ctx9jdP/9H
         +wg/me+7B7YX5ttPIVFNdnSO70pmPJToss4sVshLgWdaMC+ukXd7a6vljzW0BlF+b0vE
         aHBz38vaNvO0KhJ8PzDBrYIyDUPw552HshD1msCkLqK4oa7NvCRHEBcTFpzInFS21tss
         APgclQk74UIorRXmMb/CZolAxu1J5MTr+hpm96q2qXlV0F8B7A++ygdiCz2ofjuf4qrC
         P+Bw==
X-Gm-Message-State: AB4q+uH0vVJ4EryxT1UzWWNVEyRVhGodkOC/3o8l0fmykr5U43rtC8G3
	qPvPCnjDdRPfEb5eAJOUK7Rfn/e4ZNVPvl+oEgmofxwxFo+8KOIgXGFk5nuZkQ==
X-Gm-Gg: AZFdTZfSxsbRxYbsZ621Oinv0kltiXk6bE4Zalk/dvd3g6+PSu25nRLGXuH7xij1IHP
	e7cvMyjGMlBbSk6GTxeFIa9qC/trtuj8Ugp74gklZEJKfkrC3pxZVaMP2/xsoLiOWvatOdVhcpk
	0m6UmKK/mMp9zhYXIL8NEzNQlE5l5fOqfABgn9WyYgfsJmoD+pPDqE6vkdj/3af13E/jzwMtyeB
	9zZQGsBd16ddmzWuNqKsLqk+paOQHZKN13HBcX3/evnV10n2OCfgopPi5+xjzOws8Xd4IuxUSjq
	YRUUH3NvX/gWzP5PB482Ct40kGtHLTuZRO9zNgJ8CiNKaxIFcot8ExHEWYf2HVBdSFdFnl+HeqW
	aN9P2gKKpnRukm86wE43OBKf/XZFzxocN7Y7i1aVw1UoDpbQnHSTJYXWlVLvCXbNaOim81Bp8N0
	ezEo+v/i4a/HIUzEU9eFDmDbWSH0cGZJL9XYfd7o1Qf6ohDg+SxFVSUC7AgJW2uy6TeCHdpwz21
	vsyBaKZjfj5P0loyys/lWDdIpK8hEKb982z2zOb+1Cz+zQ6OFBGejlM3xuWYVcIGISH7byGvsgj
	qKLpUt21+A==
X-Received: by 2002:a4a:e681:0:b0:71b:3f6d:6149 with SMTP id 006d021491bc7-73ac7113c76mr5284762eaf.62.1798101396143;
        Thu, 24 Dec 2026 00:36:36 -0800 (PST)
Received: from [172.17.0.2] ([20.118.214.241])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866537172e9sm15323217a34.2.2026.12.24.00.36.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:36:35 -0800 (PST)
Message-ID: <6b2cd993.e0717153.3c4265.8a52@mx.google.com>
Date: Thu, 24 Dec 2026 00:36:35 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6950462066385093969=="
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
To: linux-bluetooth@vger.kernel.org, junlin.zhang@oss.qualcomm.com
Subject: RE: Add QCA6595 Bluetooth support
In-Reply-To: <20261224-qca6595-bt-support-v2-1-7c2117cba675@oss.qualcomm.com>
References: <20261224-qca6595-bt-support-v2-1-7c2117cba675@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6950462066385093969==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1252908/

---Test result---

Test Summary:
CheckPatch                    FAIL      1.44 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.11 seconds
GitLint                       PASS      0.53 seconds
SubjectPrefix                 FAIL      0.20 seconds
BuildKernel                   PASS      20.64 seconds
CheckAllWarning               PASS      23.46 seconds
CheckSparse                   PASS      25.48 seconds
BuildKernel32                 PASS      20.44 seconds
CheckKernelLLVM               PASS      20.35 seconds
TestRunnerSetup               PASS      482.26 seconds
IncrementalBuild              PASS      20.84 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[v2,1/2] dt-bindings: bluetooth: add qcom,qca6595-bt
WARNING: added, moved or deleted file(s), does MAINTAINERS need updating?
#207: 
new file mode 100644

total: 0 errors, 1 warnings, 41 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15123914.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: SubjectPrefix - FAIL
Desc: Check subject contains "Bluetooth" prefix
Output:
"Bluetooth: " prefix is not specified in the subject


https://github.com/bluez/bluetooth-next/pull/1442

---
Regards,
Linux Bluetooth


--===============6950462066385093969==--
