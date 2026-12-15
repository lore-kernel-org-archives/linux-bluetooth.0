Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324203;
	b=FfQT1iE0ql8uzL/UUgzWAOLfF441bvj2a3JuCxkxjjcUnblWho+OG4WXUUfBoKS1ehfg
	 Po8jddFDkHjHfm1vtgKBeRti19SpIrWtSjxTYfgXGXLaRi7QDF005zAkDxXlCDDvfo/9F
	 x3YFqn0fy+EaJ0r4jqtE7hT3mG8kQZgAsGqdeMG4yRLB/FJJpQLRzsoXr6Z7oVEMBKuRl
	 jZ4eQ2WYFCd2gW8ciNe6cHmOz6xbjw53n7ebaXrPKdHaYmSEu9MYbTEnuOG2tMj+7gpTT
	 7KUW7NXOIKd0EkiC/JU1Anu4JyJB5Ft2PprkvrHeeRPLPW7gcKJypceZmZS01ZzXk9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=DA6xPDmVD03BfsPb68P9CUncsZeiMsarWkpfo92yxU4=;
	b=sY317oNUS1fxNeIJSf7PhEu5/530uWokhXCyefREKv31l/votBr9IOrTVRt0by3iN9oi
	 SXQWUwx/udwRoKQZzu+LnqQQGbPslpQQuqWIS8YA1M9WcvUzpHV07ePA4jk2zjIVp7mhf
	 VvLVmNWAXGlEKrzUYZM1QMZ7HKtPPIdirEaBaBmdjvJ1aeL74vEsqbC24u4g7gW6prIn2
	 3G2PtsHIh5nhZypHlCsPihv5ssByD/G+Z/Pch/RNtW9OmmbiOsUKCtCxM039E4Ok2NKRP
	 8GL1hyEdNNuX681yZSrg2sSH7uOYuCr/fC/wnlH6KO72EcWah2/4IXreQ7ok+AOTzoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8KmyOWO;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD307606A32C
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 08:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD307606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8KmyOWO
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8dfe501002eso344047b3a.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 00:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324202; x=1797929002; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DA6xPDmVD03BfsPb68P9CUncsZeiMsarWkpfo92yxU4=;
        b=Y8KmyOWOnJGaZh3mf53gnjAHn/oEurCaWcwkYxTsuaadL7YzEL2I1EY4eONvIK6dH3
         pXqMKEn5Eu3yhsF282pEGxYDTxseM9nRaNJv9G9o4w9GsmKVwjEWnNM96X8+H9gTOFRr
         Ktf2CPkogFLq+rjClMkoBS5WCJjEJtZBmgC9wwLzCqK/Up1ehpd8eqakrbj4BX5LNEqS
         QP78J7XUW83xMyIbpGrlqKDFUbzlM25918ibo2FQo4Yexz26B/AXRkG4AL0GgbusIAJm
         Jc071TERk16FiHKSYpxoRk8XvMFb2CLV1HfZbf0VISGYS+UUwroinn5i7iaso7Xdzu0t
         RC/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324202; x=1797929002;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DA6xPDmVD03BfsPb68P9CUncsZeiMsarWkpfo92yxU4=;
        b=zpa5KzkD6S4V2aoNEV0/sgy/hCU7fQWUpuc7gAtqfX/YCSOlyD+Jx52aYlrkgawKFq
         sg4LuNoj2kb2IHZ+IT8Yp3DdnTHqsXKkkHj1d2hZC7rO1NbYzBTol+4vqA56PPyGaIHz
         Ew9yrLXx8u8bmkztIJlweY5fjbN6yg7yV6jIy1uUERkDxlLyl+HhUVvZcF9PI5Y/ADkI
         uqiMPTEgCzTfWxUAZQdY3iZXJ5ZIDjSgcHM0XWJvq1vuxMa3QWcSde+EZ/hQRgByf+Rl
         B+xUkDp2xNVWZDi5RTXW/w4B5n3V5av5VDHkkyD7HzEidn3ip/wKyUEprnRVDg+unsvc
         MPZQ==
X-Gm-Message-State: AB4q+uGZ/C7Kr64Vd8vtOMCL9uEdKfAoXk5CkY20M4pFn1fbgUFPaFlp
	/+uoN/SyaI0VDUb2MOOONLjkEZgfddVWIpnqxMIOO5pFkYzHdUAjUL7nkU2IuA==
X-Gm-Gg: AZFdTZfZK0LMCFBAJAmR/ciUwHm9lwFkqz2zH1ebrkUNXwJBF42PT3fxiCV8fpO/4NM
	D4CeupvFxf1KXtdGsOhT/7aKfdsUqkDsenxkAJqGYtYmVUvpELVRn9j5Ar0Ds8B0F47/XoMgXte
	0tiAYp/C5bq+TvVufj/tGFxInFZEl/aW+7zV5JBBrCMe4y21JLPOqPrpJmZV/u6itZeQk2fSgnb
	7zm5oB1d0bB8r6z5aSD0AZqRIr7nnjthmctqKBSTs+nn3AtWrGM8AmFr1jVozjoR7WtcFcz0oig
	PkKalnaoLXdgkwZ7yTqBL/VKrkC9uyQu9YcN89CJsATjyJW5AZq3+MFlexJFJUVRuUKk3NOnO4n
	u1CVyIQJLsQKnISJXukjPOkorQFQ9zX9SmGbkYN9VSMksubkhBAR9ixooUXNbS78QdlhOVJRHxr
	w3AQVH2Yv4DoA9UgUj7dD9jBqC6kXPegBt9BObedZmgSzwu7WLwiUNLJupyhwl/lg3idB1992pB
	L0NM3L1ytrexwSCIyrF7zz4JbgNki678WskPejtZZX4D8M0NZHAKV414zj43WLhHIkm/6R56PVv
	N0WvWjS3U6BeAPeYl5BRSLuzXWvajCJHtZHn8coF
X-Received: by 2002:a05:6a00:138a:b0:8e2:4cf:d44c with SMTP id d2e1a72fcca58-8ef4e47ff11mr1480959b3a.17.1797324202081;
        Tue, 15 Dec 2026 00:43:22 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-141.us-west-2.compute.amazonaws.com. [3.42.157.141])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c007sm1327858b3a.3.2026.12.15.00.43.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:43:21 -0800 (PST)
Message-ID: <6b20fda9.1835443f.de70d.25cc@mx.google.com>
Date: Tue, 15 Dec 2026 00:43:21 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2006992513468056407=="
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
To: linux-bluetooth@vger.kernel.org, axboe@kernel.dk
Subject: RE: tty: support IOCB_NOWAIT for reads and writes
In-Reply-To: <20261214-nowait-tty-v3-1-cdb54db6d94f@kernel.dk>
References: <20261214-nowait-tty-v3-1-cdb54db6d94f@kernel.dk>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2006992513468056407==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1243591/

---Test result---

Test Summary:
CheckPatch                    PASS      3.96 seconds
VerifyFixes                   PASS      0.04 seconds
VerifySignedoff               PASS      0.04 seconds
GitLint                       PASS      0.30 seconds
SubjectPrefix                 FAIL      0.08 seconds
BuildKernel                   PASS      20.94 seconds
CheckAllWarning               PASS      23.68 seconds
CheckSparse                   PASS      24.99 seconds
BuildKernel32                 PASS      20.69 seconds
CheckKernelLLVM               PASS      20.97 seconds
TestRunnerSetup               PASS      492.69 seconds
TestRunner_l2cap-tester       PASS      14.98 seconds
TestRunner_iso-tester         PASS      11.88 seconds
TestRunner_bnep-tester        PASS      3.12 seconds
TestRunner_mgmt-tester        PASS      84.77 seconds
TestRunner_rfcomm-tester      PASS      4.40 seconds
TestRunner_sco-tester         PASS      5.44 seconds
TestRunner_ioctl-tester       PASS      4.50 seconds
TestRunner_mesh-tester        PASS      4.40 seconds
TestRunner_smp-tester         PASS      4.28 seconds
TestRunner_userchan-tester    PASS      3.17 seconds
TestRunner_6lowpan-tester     PASS      4.34 seconds
IncrementalBuild              PASS      20.86 seconds

Details
##############################
Test: SubjectPrefix - FAIL
Desc: Check subject contains "Bluetooth" prefix
Output:
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject


https://github.com/bluez/bluetooth-next/pull/1379

---
Regards,
Linux Bluetooth


--===============2006992513468056407==--
