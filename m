Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749882;
	b=K5RbsiBEcL8vnb/D/yrAFzVyhliw0b1wRaT2f9z167HUwY3jcjm698ExfAXuLyOWun0n
	 UWsWvH3bxmIHYgc9ox5/CbR90lvvnM9flz/yn81DsUdtWJ0HEy5UTA9kD3B8rGv0+5/Gt
	 g+cDSLjxu9ZOwVQYMSqE/FPC3v257Ca4aGjpgfdHJINMdLJXt38cDohswa2pwZq+FQAYw
	 OjBbGdwOjk/z+58y1K5U1Kqf2go/dQT6yo3ncqHKR1aR9RVC+sDb65FS4HEyPzbeIiGiO
	 H25hEmMrIVLTyVXDv4jobk7NzH2lCZ9RDKxTKgjzP2Xla/u8RZLXhu5ZiChF2NIZy+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=cU5/5Tv0xGlPmCG63TWnCjxPxNMmdgtaEsqDirryKbg=;
	b=CqRlkouNOovACVOrSVyfBQJsOa3eOuNFWGLrByzWc8oIjsxXCsMJm2l2TZ2fesSD8WSc
	 Fe8qzGibOvEEgGfirrsHOJqEoGlt+QuHfVlpYy8TaLG6V31zyV6tMHzAsth6FJ2BJj6Ie
	 qs1RTIvfR5uk+mLv/11bb6xo4chULem6uWLDYhs5M9VxdkfvdsbCiVKgRm0jIrx1J8cyL
	 IzL7+lbmcLozA1V5QQaSPp6I+wJ0OEspfv1WL38rHdjYm14bMRw00mTLgPJ5pQef4aN5Y
	 x6XBI+7rGOyYpHz1f4Bl0Hh6VTH20fZCvbD51Dj3wErvTTUPgDo4eEoWrWEuGjYajhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0qwvyf6d;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C83EF606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 17:11:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C83EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0qwvyf6d
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-170135e43c7so11822c88.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 09:11:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749881; x=1797354681; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cU5/5Tv0xGlPmCG63TWnCjxPxNMmdgtaEsqDirryKbg=;
        b=0qwvyf6d4VzBQ903+SNSAcdIpAy3NZB5f2THlCTKslshRjD4SeCvatk+AJXJSaQ6R2
         VT0z84Ne7XZbGEUlpdqsMpn9y8vudB9Udm4YXJTbKS2i2bH2lKXGn5RaUmj7cxVZcCRN
         RxoTsDeAkY7gvHoTWcyaa0VFMAYEcHe2fKcfqPo9KGrboT8MjHgvVLY+kop2vAAg0xQ5
         G7Y7Xl2VY+BPT8RryDK4zuhWeTTVGqfJ3lQvjbalOVD91LWap/CSr02ygMhWRKnFaqC5
         A0AkLhZ1bUhaJtzzpanSRDPB3JVAL0aT+eejsDVL4/nTcGmFRnrR9PQWwZPhPwe3iOyz
         Byhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749881; x=1797354681;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cU5/5Tv0xGlPmCG63TWnCjxPxNMmdgtaEsqDirryKbg=;
        b=X4zvZyoO6aGjsKBDDSj4Sxky67zOfA95w29nZUYeUTxp7Fc4ExS6eB4OeDnmxB+E6r
         +2aPma9m+rR52LxGFZ4kzmK+2H1ZL8rBEUTiUNFWHBnaktiyVmwnpchqS2hrEDma0WMf
         IwmFI/cT4CJO0IC9OEimOy1lATNJNQKO8YZzfTCX7TrPdpn0p2ner2Pzpu6pPNRvMxZQ
         Bh660bwOAM7ge5O1LbX6ZcU+46/zPt5Mwf2NePz6Io7lzPQcxB508WBWrZMBYWNmliIm
         HzWK5wWiMV/WxGOW4USHTh7v1EtTFxnMEV/yzE6a6ROMLLwOjot6L8C6r8Qtj/OxR4Ms
         Sk/w==
X-Gm-Message-State: APuU4Z/AwlG0kM82FS8dgseq4Zm5lAxnOOetYqOvaWnqLO/q21Ooytd1
	hHAGLCRpOcbgQX69AP1w/O+7pJ2dmqnnqhMZORxk768lcJ9F7q4o8synZkUggw==
X-Gm-Gg: AZFdTZe6Q1pXtVRV2ccSju05hFiDPc7RqMxGKH5tOipNi5jnbOT5VbEXERohS6hg2D9
	lLaYgpeRrFX0Y5hACkhvxWGU+gOvR3YsktTPanxlHadOzYzUn4M5jqBiC6Sfoj1xZZOxYJUOaBp
	+K1DFVAxevx8B2/7A6dwK9a403EPbj4IE2UTxYkEKM4qYlJBT4BveLwYpK+K3WvdEhSgQDm0QqB
	jlZovDTNV25q/ExtxPMpYcDmJsx9ZH88JF9uaIZhT9As3MEkepGUohWH/HGhizgGd6PlBgfxyk7
	r63yN1LrDtBYzp2cbVzVCRNN7ROWoM5jgHcC5YGXXktmku6oyq5NHM6zaP4x04CfnRZ6AGu4gcq
	Dk9nH+XBINxjPOkIcuV6RQHwXMTRdyvYvYeSjaVALafYDcw/VSrpRdss3iYv9lA74Ptf8Y4EHGS
	z0TxRWcbtW/mbYuxB7Xc3bSGRb9/qF0Yulfo/s7AZcvF0IvFeMWhUfOOassjriSPFLY9xP4ZLET
	kG1on1lDGTI1zHLxgNgQ1OpNwaKxWmu8wHNrOOpUL4e7/r5wqU2QM81+7sNliRteg==
X-Received: by 2002:a05:7022:282:10b0:1b3:aceb:b8dd with SMTP id a92af1059eb24-1b5d711d182mr14204086c88.38.1796749880567;
        Tue, 08 Dec 2026 09:11:20 -0800 (PST)
Received: from [172.17.0.2] ([172.182.195.147])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm61086605eec.2.2026.12.08.09.11.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:11:20 -0800 (PST)
Message-ID: <6b183a38.48c105d6.36f0f0.1cf3@mx.google.com>
Date: Tue, 08 Dec 2026 09:11:20 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8151293407389025706=="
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
To: linux-bluetooth@vger.kernel.org, artu72@gmail.com
Subject: RE: [RFC] Bluetooth: Add a default CE length for LE Connection Update
In-Reply-To: <20261208-le-conn-ce-len-v1-1-33e3cf037ced@gmail.com>
References: <20261208-le-conn-ce-len-v1-1-33e3cf037ced@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8151293407389025706==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1235479/

---Test result---

Test Summary:
CheckPatch                    PASS      1.54 seconds
VerifyFixes                   PASS      0.08 seconds
VerifySignedoff               PASS      0.08 seconds
GitLint                       PASS      0.25 seconds
SubjectPrefix                 PASS      0.08 seconds
BuildKernel                   PASS      31.10 seconds
CheckAllWarning               PASS      35.25 seconds
CheckSparse                   PASS      37.73 seconds
BuildKernel32                 PASS      30.76 seconds
CheckKernelLLVM               PASS      34.49 seconds
TestRunnerSetup               PASS      752.28 seconds
TestRunner_l2cap-tester       PASS      14.95 seconds
TestRunner_iso-tester         PASS      15.08 seconds
TestRunner_bnep-tester        PASS      3.18 seconds
TestRunner_mgmt-tester        PASS      89.25 seconds
TestRunner_rfcomm-tester      PASS      4.55 seconds
TestRunner_sco-tester         PASS      5.64 seconds
TestRunner_ioctl-tester       PASS      4.66 seconds
TestRunner_mesh-tester        PASS      4.48 seconds
TestRunner_smp-tester         PASS      4.37 seconds
TestRunner_userchan-tester    PASS      3.21 seconds
TestRunner_6lowpan-tester     PASS      4.45 seconds
IncrementalBuild              PASS      29.07 seconds



https://github.com/bluez/bluetooth-next/pull/1313

---
Regards,
Linux Bluetooth


--===============8151293407389025706==--
