Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350266;
	b=XmJFh/ZrbzOKrXVhtxljd/nipxi8gvDZ3SYS5OCSqo10IKXDjiq3GK+VOjOdOzUlb0aE
	 aGNqLY/jXkARCfhioC1qpgSyaNUaSiIvzbkRWwH3aqNxIDjAK/GTdz1e3cZapa8/fO/VT
	 dnnAjtun+IqzuRB50Wsr3KtlWejxSLFf8WR8AFfyCh6vE9iMyyqKU/9ivJ9sr59QMUpX+
	 bT6zauEPJG0fpHRPQhnrEq10DaExF0PW7UjWPItBSE5bhQsYH+0J8SLxeLNExu836ZD+d
	 GYLqHQisHqmP1dGINLgkt8CspdbsPCZ+ZwjQnuFOZP51TSkxSI6hNMHs5gvD4LfO+XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=oUkcLndn/d6sUKAlrSj1qhlxEPjQTsUScZ+I/jXD1CA=;
	b=qw3oIVJi3o21xMtGwF1YfyI0ugr1LpzCOjsHMfIYweQxyRkakS/tel+DhygqkccsJzig
	 igtli0WaCorZ/kDoGn8q2TrFoxAzwOfVAhowix5NIxXNPejOt0f88/x8vySfxx2khynGE
	 su1LWm8CPyuAKsL0aTPAcL4v5YZeFeY3h9fGZ5wjkGZmlxOm5yvh9vDBttoewLT0tDEi3
	 khiv8I/50XkQcgnzV7UE4NlPOeBAj18uqLotL7Zg1G3tbf9wSazTXMEwGAuzi718D4Dai
	 arvLDzt8gdCvTrhodt1JcbD2Y1hveE4nT5iO7ihVSKTITQag82vWUBTM2ja/KJ0hFEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MCltmicm;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A86E606A32C
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 02:11:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A86E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MCltmicm
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-4ed6d69bdfaso349928b6e.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 18:11:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796350265; x=1796955065; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oUkcLndn/d6sUKAlrSj1qhlxEPjQTsUScZ+I/jXD1CA=;
        b=MCltmicmIVjRmYTjdetPffrctxgr9ehJrXjlqy/HfhJmLKx4AyGETgcTZBF+nIeSii
         PbIBqk58i3yjZan0fPSPcGDp/3y5Bw64Tue0EujEoaDDLgibTzZE7W4IOOfSmHwQfZGa
         uWX9ORjXOxr0FHi56EQZjmGqOHQm6s2XBTJWNsU4ukenMwaJe7JxtdUFBURK7N98HgDk
         vrdN+Ze7P+zRDeNuuKBC6DZj0r3NM+tIU0rcUJF2ueNhOmqEMt02pUrr0p6iO1RRt6n7
         gwfAGElHVgZ8kHD1XjJ2gfbnjYdk3DqUNosMwyH7tqHhmORwBIcvfsP7kfX4sVIUkX9E
         udeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796350265; x=1796955065;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oUkcLndn/d6sUKAlrSj1qhlxEPjQTsUScZ+I/jXD1CA=;
        b=tlAwx9zs/9IhD41EEoppzC1Jrr/TO81a1vmf7TPxQycWjLbgbre0ItNHcZYKqfHo0Y
         CvZNv/qH2HUegwpbdhAD5hpsl1iyjOgkKRy0Ji3Fj+/mvjBt7rbXsQaSELiPvpQ/TFrt
         9fegZu++mZVsuZNSaR+MCyOQICmSABIuBiSzHomGDES2ax/ef3zSxwSzYPrbLS08hJF5
         wZO0wLUcYx8jmj7n6Bia7HWkzWiYElsuOjovfPyVPWB9rWh2+6LsP+jX5P/QLWuhN6tc
         arw+U8odDTB66ok7ShlhWPwDUGCuKf2rNICFyfsbyPErzS2agSUIYUFDwBUBlfweHjOR
         2d/A==
X-Gm-Message-State: APuU4Z9F0tSixqEB9g+RpG+0LV6XkmHq6iAH4m+ACAno6fQBC31maPsT
	R8KU1hGhjUKUFcMQpdCI2XUedgZLFVFQvxVEJJ7LnW/pNNSjegxMRCIcTOggLQ==
X-Gm-Gg: AZFdTZdYUQR8IbDkTCrXjSNKSGr/mMPStjB9TpdYokKMZGq3ccpEfDSn13+j9wSF4bZ
	/br116TquzCEKYy5UgqQEY9UTSZNiMPAAeJERS5q/Auqaycx1UTrkCaNG8kLUbbVhEONdy6OHFp
	K5KssF/1SI/sn/7id5XdMdT87W+Q1nN6L2K8rMQSfS7EMtAjrtl/D8wFQfRqfvTxgkFZj5jpawr
	PVlaGXmXCT9BZbmuznTl2+trl0x2oOAALwvgmARJyvIgt//ienDBoRbKG3hBLaWyEP7c95FIz3D
	wFWNzzNUDFzP3DPji/bgPXQbDQtzMIdKbUz1hbsKiSlw+cGDhIx6yRltJZ+fMFHh0OEtSTfWdho
	I9J0iDEiJMcgOl/Erw8Sp4/OhrrnqyzZQRyGodbRJVS3tZ+yMHUkIUdSTNuAGoVb2XqeFReekxG
	3IUcMSduZY6wQfFB7KvzP8r7HQG5hlEBRmbVhFe2qdJfHkaVJBDgZDcPr8FPn3VG+ANHwSCIlcj
	sn0P+UfK/e4bwTz06pz0EORpDfxWpmIOCmKO5Hju4lgboo2jlLLOmrKhtvRT18=
X-Received: by 2002:a05:6808:10d0:b0:4f3:36ff:e521 with SMTP id 5614622812f47-57f20835236mr609140b6e.58.1796350265254;
        Thu, 03 Dec 2026 18:11:05 -0800 (PST)
Received: from [172.17.0.2] ([20.84.150.202])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6a7d01sm592997b6e.8.2026.12.03.18.11.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:11:04 -0800 (PST)
Message-ID: <6b122138.5f2b1e0d.18f06a.3ccb@mx.google.com>
Date: Thu, 03 Dec 2026 18:11:04 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1058346825921543182=="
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
Subject: RE: Bluetooth: LE connection event length requests
In-Reply-To: <20261203015454.3566161-2-cochcoder@proton.me>
References: <20261203015454.3566161-2-cochcoder@proton.me>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1058346825921543182==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1230049/

---Test result---

Test Summary:
CheckPatch                    PASS      2.16 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.09 seconds
GitLint                       PASS      0.51 seconds
SubjectPrefix                 PASS      0.18 seconds
BuildKernel                   PASS      22.68 seconds
CheckAllWarning               PASS      26.41 seconds
CheckSparse                   WARNING   28.37 seconds
BuildKernel32                 PASS      22.99 seconds
CheckKernelLLVM               PASS      25.34 seconds
TestRunnerSetup               PASS      543.67 seconds
TestRunner_l2cap-tester       PASS      15.30 seconds
TestRunner_iso-tester         PASS      11.30 seconds
TestRunner_bnep-tester        PASS      2.85 seconds
TestRunner_mgmt-tester        PASS      84.79 seconds
TestRunner_rfcomm-tester      PASS      4.13 seconds
TestRunner_sco-tester         PASS      5.13 seconds
TestRunner_ioctl-tester       PASS      4.25 seconds
TestRunner_mesh-tester        PASS      4.15 seconds
TestRunner_smp-tester         PASS      4.00 seconds
TestRunner_userchan-tester    PASS      2.91 seconds
TestRunner_6lowpan-tester     PASS      4.10 seconds
IncrementalBuild              PASS      37.07 seconds

Details
##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1276

---
Regards,
Linux Bluetooth


--===============1058346825921543182==--
