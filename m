Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048996;
	b=tRF6PlBoVRGMKg0CHAIVc8PUGvIRH0/mYylkny7OrVwIMcIf2O6w8191zm9tVA8OY/S1
	 HWjXZ1fILxd2MXD+Yn8e3Q3DqEISkqtWkptu2iOXYjxhaSEB7Ehdr69+E8Wj3hA7udE4T
	 QmetxmC7cR1rUuoJtIFSsq5r7umDuGNFhpMWx8J7uyHCF2ensRvKSD88FxjsN8fDIXGkq
	 b958msMQGvOp34iKwNrybj2a+pnUnvAvMc3x/EW/MEPj65lZQOYA/lS5iJzm8bxxrBE1W
	 +oNZSP3i5IrZLYbG7Vgnskm01UTMqOBLTxutggkFisYJ6UhX+EG5Ge+b0DVaeEymvuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=uh0vkiNkVB+xr4Rq7pWOHfkzsSIi9wKGkbVYMG0mfVc=;
	b=1J3BCCQ1GFRl43mNKXedGSPu06I7N/J+Iu5qUL/zvLPeJ1xy0stA8fTrR8nH3Hn+5diS
	 fHhRJvETCSjwTSxIcfm2FmQiFNme78uvqZdx23CeixrZMaayndHCoftojdi7kZTrWyDk4
	 ngIyH0tIUVGt24dgtoXDqS4og61/gDFvWFFtd3JI+3QxsUb2MQHl9dOsvITGuFXfvO+Sc
	 fk9AX7WcwmgrIuTDSjFf/FNdRq36ytf0tHq9HmtBGC3c9QZedeNToqhevSaYY+L04p9xS
	 Ow5mZ3iZ6IYPvyI+BpebZWhvRLfB/EBAL7ZJ2EqHPKmdVx6U+4vOtZkqvpx2GrMe/fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Q+trE/su";
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A6D5606A31D
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 04:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A6D5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q+trE/su
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so695319a91.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 20:16:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797048995; x=1797653795; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uh0vkiNkVB+xr4Rq7pWOHfkzsSIi9wKGkbVYMG0mfVc=;
        b=Q+trE/suthtyT76se5MihOHuFr/vWgvZDRaE65NZIpgSfHY8BX6vNXKMx7UyF/DlEy
         rChfAXZAlnYH96fdCJ3C349PIcSDpolQ6EAAxDDRQKDF/1gJmwa1Ym17mDxyTYkLN4T3
         VOTBUdOgXmJL8vs+6bmBFXh2VeiUO0J956DHxUUK+qNESoggwgPvlJKJfgyimcodkqMb
         83akvOyVnRTi3R+N39rty6R6clEl+SC0l2/yX/DmG5aaqq3hiq1H2FdnWav6fnxTFi2f
         d6mh5JSlw0FtYXTD+n8ZZpiy4iehtnMPOQLDzOapAFwxRkFPC0L0maCAzStg2+e/kHm8
         +YCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797048995; x=1797653795;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uh0vkiNkVB+xr4Rq7pWOHfkzsSIi9wKGkbVYMG0mfVc=;
        b=yFQ5TKqPYhlUI/i0ULUp0aN15mgUmYDry7j4mdLvuXZa3UyX9JqRDhfTaFMW63Bidw
         dYcn1tZFZSAfJcggsseflXHz+lRzsdKnJOAoH1JRk4CE9dF8s80weYR/C7lmqAE+JSXN
         s/rdqQ4QYdbndVVUH6CdoDC6r0q17UgPTmx3z0aeXwX2JTcWHYIsLzIUtKHSEYq/iYfD
         2w21SeTRglMqOrtfRsxgF9zSZaxs9nGeGeOZoLBFbdQueuEu9KWAlpF9m8Gn+82NKuWJ
         M47BwhGwAjHak11vrN9bQHbuCj3+mMvH4pEn7n2bNCMxGbP0II4yuv9aTu7J9VhXxrOn
         WNwA==
X-Gm-Message-State: AB4q+uGjR++YZOh6uajxQOou0jOpNL/2gk0i/1zGhP/1FTW1cuyJMre8
	qbtx43xgco3nQGVO/yeHam8qX59dWkhSO/EmEPsAWZ8EwBu3cfc96DMAe1vwox8v
X-Gm-Gg: AZFdTZd+738ZVDjZSFeuH04gOI2AYKvKkAPf3gKu0pdXsFoa2EiGC52LIvHxjKZ6ZHA
	SCbMXGRAQkedwZDl2d6GE8208gkYBrY7wGr5HF4+cNgkcRZPZGnwnXfSoVzHSEke4tu77Fhd7w/
	s5frE1MlOSuwkXHtB4Tg2Lh7miBlnkVxIB9COkYjgwxJ6rVbj4jX39tECVsNe+8zTlg77/pZMrd
	n5koycD4Ef4Zo52VgfeeLUH/xKtVI/f3gqyMx2ZK1aW362vIVGlfM6FRRDbmctBOpzwcqK9SHfB
	r3h2XaZxdBPnoBdbAOW3AKQIbLZh/CxCHHGJ8uqQQaJYhNifuzNDYjJmjpXKXQ7RhW7ABIfYzht
	cckMbs68kYWku24uB+hwSCh4Q/Fsk/6INpQlmBi7ex9dr8CeL+aukU/375/vx70eCfyvIUoVebX
	gNh0dDUCb3b492Zg6ZnYVmiZH1XDQZo/4FKIWIJcsFjRI/kE0mCFUblH8rcZvZGewnkoIlJNPlU
	FyJXLBK0AuR4K3d3s7Rd2IGYoVSw0L4Fmufc1ffXmkxc6yasDN+XrnR8SIptmeeFi/Rl+0qBq83
	kH6sA5u3aoLvYs30eap5TQ3tgpM6GhliyDGfWHE=
X-Received: by 2002:a17:90b:4406:b0:3b4:a63:d55c with SMTP id 98e67ed59e1d1-3b8e067f01amr574169a91.30.1797048994665;
        Fri, 11 Dec 2026 20:16:34 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-50.us-west-2.compute.amazonaws.com. [3.42.157.50])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4c2b03sm6522601a91.8.2026.12.11.20.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:16:34 -0800 (PST)
Message-ID: <6b1ccaa2.c234539b.3d746f.c34b@mx.google.com>
Date: Fri, 11 Dec 2026 20:16:34 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2338022667623209495=="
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
To: linux-bluetooth@vger.kernel.org, lee@kernel.org
Subject: RE: Bluetooth: Fix L2CAP, SMP, and HCI issues (batch 2)
In-Reply-To: <20261211145535.4008466-2-lee@kernel.org>
References: <20261211145535.4008466-2-lee@kernel.org>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2338022667623209495==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1240072/

---Test result---

Test Summary:
CheckPatch                    PASS      4.50 seconds
VerifyFixes                   PASS      0.04 seconds
VerifySignedoff               PASS      0.04 seconds
GitLint                       FAIL      1.30 seconds
SubjectPrefix                 PASS      0.35 seconds
BuildKernel                   PASS      20.40 seconds
CheckAllWarning               PASS      23.31 seconds
CheckSparse                   WARNING   24.67 seconds
BuildKernel32                 PASS      20.33 seconds
CheckKernelLLVM               PASS      22.24 seconds
TestRunnerSetup               PASS      490.09 seconds
TestRunner_l2cap-tester       PASS      14.92 seconds
TestRunner_iso-tester         PASS      11.76 seconds
TestRunner_bnep-tester        PASS      3.12 seconds
TestRunner_mgmt-tester        PASS      84.97 seconds
TestRunner_rfcomm-tester      PASS      4.43 seconds
TestRunner_sco-tester         PASS      5.42 seconds
TestRunner_ioctl-tester       PASS      4.62 seconds
TestRunner_mesh-tester        PASS      4.40 seconds
TestRunner_smp-tester         PASS      4.31 seconds
TestRunner_userchan-tester    PASS      3.19 seconds
TestRunner_6lowpan-tester     PASS      4.36 seconds
IncrementalBuild              PASS      70.85 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[4/9] Bluetooth: hci_conn: Acquire connection reference when reusing scanning conn

1: T1 Title exceeds max length (82>80): "[4/9] Bluetooth: hci_conn: Acquire connection reference when reusing scanning conn"
[5/9] Bluetooth: hci_debugfs: Reject vendor_diag_write() on unregistering devices

1: T1 Title exceeds max length (81>80): "[5/9] Bluetooth: hci_debugfs: Reject vendor_diag_write() on unregistering devices"
##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1348

---
Regards,
Linux Bluetooth


--===============2338022667623209495==--
