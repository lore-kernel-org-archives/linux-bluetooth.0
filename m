Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394519;
	b=GAkTGl30Jmg5SOqJNZy6zFLlE1WBDzZTSCwMvy29SXVWCP6xnNpROWIYY6N68BylaJyd
	 LQ9n6afRh8hU0XM+GZFleR4LP/4+b7+8WwZsygLkKqR8jGDTAdU4EauU32tM9K4CaR3ia
	 icL4MuAx41fyYlZoEA18LMQUEQ2w+5ASKQp8/xqZ/CvhAVcNdLJdFfNf5a0Ck2wVF4GgT
	 7NqWHMNhNuc1dZkXX1s6S3RZQbyJPibxzTZLvuizn6MDbWgvxxlUNnJDwakuni6gCzbu/
	 GU2A9171OusGA/IS32Uq9C/GJTff6IYBm6JdZ6bSU6t0psNkI0s/lEfdwEGvIDyWRyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=QBPcCewGcSwSW+ZssmA/prZAthCoiTIE2xsPFbwFFzQ=;
	b=CWSf5daAAemwCdNUZD0+nNKEXg80knZ00/RQlIZkYO5KNWmehZvkofynVqEHaUTJ9Cjg
	 K8c8+K0XfKf3CqVklegU0vnyOJABWj983MrcKxqs8grJpHQZ28JibyrJ2so+dKxMCrSGB
	 JU4mJLqE9BYxUa3f1hJxjKzDuDvIWkgeYyoWjtKD4gBGaXauSenkYfd2kyw7JR7fsVwdh
	 fLuj8u0T0HLzSsJsj5KpMKCUIBZPt2RnRrG6IKVmYyfHqJWiNFFVBIjlF2tXY4E9KNx7h
	 cgLVZ79oPYTgb3PaHQTY+EccMqeelFypbNh9ASx16/fRLM0TuCc09btz4SOaXfNQQQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hKSXEOCk;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE54C606A330
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 14:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE54C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hKSXEOCk
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55d03bfd477so9383781cf.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 06:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394518; x=1796999318; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QBPcCewGcSwSW+ZssmA/prZAthCoiTIE2xsPFbwFFzQ=;
        b=hKSXEOCkTUHpO7PxlY7kNue4A0sXgfqVFz18j1cRWy2UMwXls2ZaO2Wwp1YMScZAp5
         K1e/1ZSlopITCG4+pxEZtfQc9gIhYVYRAulSYIkrEP7AeZayWqWbEILGjNwJksrHuvAi
         Rhd0rFhuJyBocawl059olNfGjIvN7jhy/tMLxXqmhpGJNIe9J7vLYPHvRw9NNgaTF2nZ
         j+rG/tMDIg0CE9yXItOVFph8qKS+S4uzJ9mM21PUESyv9gyeHGN7o4vCK/3bBoyUa4D1
         09BREuJuuonL6EiT0S8puVR7EJy0v+Aj5KM89TcA0qhRLmYd4IDa5cy4TO9jwJ8YwUFE
         /gSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394518; x=1796999318;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QBPcCewGcSwSW+ZssmA/prZAthCoiTIE2xsPFbwFFzQ=;
        b=IPn/0GYOdrJmz/3UApPNg2DneYEqNQ7/ADMCkFye/8P6UUrxIE7yOnDDoj1tyBVWaR
         uWTyy70CR4ipPWF9NoLnQdzIszhPSNCq4qRB6ANJtWbnQ7hC3vFs5WrQzEHrdPoTwD8V
         or9f7B7n4XIArPA7UfcPxRTMiajUXlWB23u42I5jRENw/iX6vhogh3LPzUfCwCLX+X0f
         YCFq9J/P39IWP4CvweGuFBx6P36O+2t8FUikL4itTK/3G3BW5OqajS8kfHH1V8v++CLg
         BDvEV1rErkrsynJG6vIBHC7oZdcLMa3XnzwNh/8ces7slh5zoaMgV9ANZpaFkLElJiTq
         akGg==
X-Gm-Message-State: APuU4Z/fAjNx7UNXsqn6oJqiA+iVIPOopBd2CmNgCRK0NLY92snpOC2n
	zQZ8HRBq1a3H+mSa4gBtVibBytpIyvnw9el/bFjWjW0fx0kEl2z13Wk3M6PIqw==
X-Gm-Gg: AZFdTZdURGkuUuau+TtrWW4PmWxcYzdvDEAzXb2aseVzOy3nF8tauaHFjnepCh+seqj
	/c2cq07hrgJfKU3oaC4TpbiR7V8G+YSekKloSi4LtkM5W6NpKE4LFB6cCIetj3STRG/uK+DDHzB
	igOiNFAN4aEEoS6Y0B3VOMuQn9YIbdRjRb4xPKn7eOV8qke/RAhaSpX06UW7O7eJd+r4N099TvJ
	SqeLzA5tmFDR/KhY1DXNYTrtQFCENZQaSF6j4MkuhTmGSxDOf6OA1fDNCAKbMPwwQw8Vayv+E4c
	wk/72oBsEfoSKuQj5KDyXcYy8AUEMkQGdI0+9L9zAd1E1ddsm0/4BWbk9rDywmabnLwm9wg+R5a
	WfKrc01KClstJNutx6KnN+Gu9YTrLFmNd08WiwI1aTw+ki7iyfAjWq9ZuYN8kNw/8cCSWOqPE6q
	ouG3E3KrZZ4l/YLOAfBKJ5AV7mFYJGUnbKGu3NGwiNg2+iavX75snvChTmICqwpREaAijr1/h1r
	e6bZbtc5q0OE8HLzixtVoAefiHs5CBKmlEgOn2to3h0Yg+Ww0b0IKitfMlaoy4=
X-Received: by 2002:a05:622a:4c87:b0:535:f92d:5c00 with SMTP id d75a77b69052e-55e38da2fd0mr29434721cf.76.1796394517601;
        Fri, 04 Dec 2026 06:28:37 -0800 (PST)
Received: from [172.17.0.2] ([20.109.84.194])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e366ab70bsm22127791cf.29.2026.12.04.06.28.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:28:37 -0800 (PST)
Message-ID: <6b12ce15.a56822fe.129b2.388b@mx.google.com>
Date: Fri, 04 Dec 2026 06:28:37 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8450071978395048977=="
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
To: linux-bluetooth@vger.kernel.org, luob87709@gmail.com
Subject: RE: Bluetooth: hci_conn: fix use-after-free in le_conn_timeout()
In-Reply-To: <20261204072408.486-1-luob87709@gmail.com>
References: <20261204072408.486-1-luob87709@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8450071978395048977==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1231618/

---Test result---

Test Summary:
CheckPatch                    FAIL      1.34 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       FAIL      0.33 seconds
SubjectPrefix                 PASS      0.12 seconds
BuildKernel                   PASS      28.88 seconds
CheckAllWarning               PASS      32.53 seconds
CheckSparse                   WARNING   34.66 seconds
BuildKernel32                 PASS      28.72 seconds
CheckKernelLLVM               PASS      30.76 seconds
TestRunnerSetup               PASS      669.89 seconds
TestRunner_l2cap-tester       PASS      16.01 seconds
TestRunner_iso-tester         PASS      16.75 seconds
TestRunner_bnep-tester        PASS      3.13 seconds
TestRunner_mgmt-tester        PASS      87.20 seconds
TestRunner_rfcomm-tester      PASS      4.43 seconds
TestRunner_sco-tester         PASS      5.53 seconds
TestRunner_ioctl-tester       PASS      4.52 seconds
TestRunner_mesh-tester        PASS      4.40 seconds
TestRunner_smp-tester         PASS      4.35 seconds
TestRunner_userchan-tester    PASS      3.17 seconds
TestRunner_6lowpan-tester     PASS      4.34 seconds
IncrementalBuild              PASS      27.34 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
Bluetooth: hci_conn: fix use-after-free in le_conn_timeout()
WARNING: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#117: 
From: "Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>

total: 0 errors, 1 warnings, 0 checks, 121 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15053372.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
Bluetooth: hci_conn: fix use-after-free in le_conn_timeout()

3: B1 Line exceeds max length (96>80): "From: "Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>"
60: B1 Line exceeds max length (103>80): "Signed-off-by: Bin Luo (University of Electronic Science and Technology of China) <luob87709@gmail.com>"
##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1288

---
Regards,
Linux Bluetooth


--===============8450071978395048977==--
