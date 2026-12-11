Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987706;
	b=jxkeQzaNNPsSKKuX8Tcw8ynPrbUlCgbKFhIUJgG7j93bzvOTcYVpPQD79InoWxdbUtIH
	 Dq7PpsHYD6X5QPI5lLfqVNSfkH0NFlPFI8JZf5NrSHOflR5cdTEta1lBOI2r5Olp4OBFT
	 SsHRSH/bkRUxdRQiwUELmqfVSI7Jz0HT+SsID/oX9X/v3gp05HlnuTDvF9SrUyZfaoR9E
	 BaLeNYSskSnOr+s01mjyY7P7eG8mRP+9NnfM49h2duJdXt8cHGsTtaV78feW4btroA28P
	 Itg86uiB4/GeSNDCGEfGBzWFlC8zvwMvISvbDWUB9OjOgJWO6Uu4BMgSFZ47S99lnMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=glwyIyth3xU9AA+TBYfEbCJR5VVPaItH7nE5JJzsIFA=;
	b=QW74oJ3/gc+WNchnkNoOBS51BpwiKnkDAKYsb9D7C5xwyx7RDj0Uq5KV00rCYEnXgx5r
	 fbu9H9XWfxrakHlLnHyWD4btuVMZNNbfgJr434PfO9JqcfLzWfXO72R2Olv7Mtn7aE+1e
	 I8jm9P7poqDLqW7cqEVJR+bpZkJ9k/DLB5LOZDOU+MnXhWaC76z5GDJwpl4tvCcQahFDb
	 Zh6zyOHkQHXnPK2NBOnlBaM2vCyXDKwdwhqPMHiFQmXt79xgEeAnw+yfYiGbiTQhVU2Yp
	 Dp+RVxUNsH+dWNROTG3xQACwR6fkWqgFQpsY0UhKUUOdfAIef1prh4yh229FG+wWhrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gIsT662k;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E8A606A327
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 11:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7E8A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gIsT662k
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38699cf08dfso984157eec.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 03:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796987705; x=1797592505; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=glwyIyth3xU9AA+TBYfEbCJR5VVPaItH7nE5JJzsIFA=;
        b=gIsT662kVA79XaMWG02Jg2eWtL8zTH4CGVZkvLyWhIj8GHmmoXEif/G7NepZfZ6LSx
         AJFdtUahdSuCA4Nx0f3Vj4mX18N2gz0Tc6DXTvgeAJzyif/mcFnzn8dK2kGdUD9CeKVk
         BT6i8hcMQme9s/b0C69MDMAzp2mItCKgC7lDTQ880A+HFOCQpmJT86TaqKu9sSR6hMkb
         nDRJPc/w2AJIzdqP1N7VmdGeJDxB5cyH82CWkyYEzWjcXnW9SEJLnkVp1bkgsz6Fi8w4
         1XUopgHpDdn1cXgyqESZt5Eja7IMPrrAsN5n/8p400ot8gAZW5bImxTwlExk0L0ElDyV
         JYgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796987705; x=1797592505;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=glwyIyth3xU9AA+TBYfEbCJR5VVPaItH7nE5JJzsIFA=;
        b=cbx0FDJ5q9krNLDW11EaZKa2HFEBFZ2Ux/7VxgjhYSoJV8zJFLiuqSdo6AgCknxKN8
         1BZQyTA4YCXfr5FRKjVWobKvJhLVWo9EZId+1VtR6b6LxzCOWdALWQAKjgmT+JF8tzjJ
         0rfHgle4TG+qrwjfx2OIbDad2eXvdM85hUjQ+mhcCuJ5IdRDwp7soF4KolPSt1iiIxwf
         /z3uuELfSc7vDZ5GbJRM0jT5z2sygmOQoftgytrvK99RvYH9GHggxjFmIlMtWE72P5Gp
         Ac0U1BpF48Be5A/G3frrTHqU/18y4/RAtqPbYzoc+PpP264u3scaurZddL/f+BDkfyK1
         f9sg==
X-Gm-Message-State: AB4q+uGHo8yKLjTvU6zATqElkuSnZPCaIO5mkXs0q6hYgxgqhn+ZXS6x
	wSyxZiHp41gchTMMQ9EH2HKAC9KotaNE2341sdzdGB6poubvqAksFifgfBu2bKI/
X-Gm-Gg: AZFdTZdg+s8U1X7TI+O9W/uqT5J35LPvWpUBtaaUFlQskz41fy/M5Kg4V7mPB9axpNY
	rMmEXUs6X6Znj0CFYrrswZ+ukS4vndewSQ9voxwMA0edBj0s+w1sTLFljnIbdfDL0AOcMuwJnDP
	ZWqwf5Xa5bGnSC3UI2cdKEmyu7oadi8npr7KBi7nqfuLAEyDXIbU4NQT8UY1g6qelLvxdFXSRXR
	ljvJ46IJzSnnVbE1ZXjb7yBuL/5gFXqliEn1VdeEd70AneM1LUNv/NmO5v616fgF4Xu5WtIX+/2
	6+8LQmmFrvV+5aLwlbrWQPj5/xPNeY8itVZ9kPFzOany2sfPFXuYk7N0eUmgyeGRHqKTNAuyIYT
	LviD4m8J4KQPrhMsixa4XncZYl4Pf21UrgyZRQD975rNUfPDyfTMXoBC7bj6FJAmVASE3c8XJpH
	JvGa/mw7xRIakj2LXC+oIriok+ge0XsKMDW/rnGDjR4Ifwnlr0Bm0aNVtBd6Us+Zs+JkU4ZXzjp
	vDN294n8UnlsW5uwHeG4IsuG1/KQdw9AhnFP8d6gfe8ykJbxdeF6nS1tzOsxLGKjdyzgrarQKu8
	/4v8c8BD
X-Received: by 2002:a05:7300:7246:b0:381:6b5:56e6 with SMTP id 5a478bee46e88-389e36212b3mr2537001eec.16.1796987704910;
        Fri, 11 Dec 2026 03:15:04 -0800 (PST)
Received: from [172.17.0.2] ([172.182.211.17])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e773d18bsm6302328eec.5.2026.12.11.03.15.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:15:04 -0800 (PST)
Message-ID: <6b1bdb38.85bacf15.21799e.96d9@mx.google.com>
Date: Fri, 11 Dec 2026 03:15:04 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1613915238207592024=="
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
To: linux-bluetooth@vger.kernel.org, zijun.hu@oss.qualcomm.com
Subject: RE: Bluetooth: btusb: Fix broken HFP over HCI data path for Intel controllers
In-Reply-To: <20261210-fix_hfp-v1-1-b1abf827d314@oss.qualcomm.com>
References: <20261210-fix_hfp-v1-1-b1abf827d314@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1613915238207592024==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1239406/

---Test result---

Test Summary:
CheckPatch                    PASS      1.50 seconds
VerifyFixes                   PASS      0.08 seconds
VerifySignedoff               PASS      0.08 seconds
GitLint                       PASS      0.49 seconds
SubjectPrefix                 PASS      0.16 seconds
BuildKernel                   PASS      31.50 seconds
CheckAllWarning               PASS      35.23 seconds
CheckSparse                   PASS      37.67 seconds
BuildKernel32                 PASS      30.86 seconds
CheckKernelLLVM               PASS      32.97 seconds
TestRunnerSetup               PASS      747.17 seconds
TestRunner_l2cap-tester       PASS      15.70 seconds
TestRunner_iso-tester         PASS      13.10 seconds
TestRunner_bnep-tester        PASS      3.12 seconds
TestRunner_mgmt-tester        PASS      88.95 seconds
TestRunner_rfcomm-tester      PASS      4.51 seconds
TestRunner_sco-tester         PASS      5.62 seconds
TestRunner_ioctl-tester       PASS      4.60 seconds
TestRunner_mesh-tester        PASS      4.47 seconds
TestRunner_smp-tester         PASS      4.32 seconds
TestRunner_userchan-tester    PASS      3.27 seconds
TestRunner_6lowpan-tester     PASS      4.44 seconds
IncrementalBuild              PASS      31.54 seconds



https://github.com/bluez/bluetooth-next/pull/1344

---
Regards,
Linux Bluetooth


--===============1613915238207592024==--
