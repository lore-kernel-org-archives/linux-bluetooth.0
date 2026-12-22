Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939397;
	b=StDwukgFdnbNyKVkI8075sF1zg5VePRBR/dLboo2AjTuFB/tVTblypwnuXNEiVR1Tf1T
	 7RG/S2zdkmkwiPhE2xktdX5852g1UyLbkDL7vbtQn+r2oGzJVSxwFWB9OkDH2n2t6iKVD
	 wjbf4tHBzKSFwcnHXMRz5PvzRC3mQ1wpnbGEMGPLdaJtr6zfC3VjY2nQWKQo/poxJ0TPU
	 Pa4VWywOTw8zx+h7IVm1zYN34mgHzq0pzxhcgJk6FhCOSEDe+qAh+fwQTH39uGkRGCbHQ
	 lPdRoee7xP8UinDwxlyRhNv8V+CsU2tr1SoQZficgCvDX2TG8e01jUdwKj4uTqnv1Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=zbRzzVRe+O2OAFw5OeaCuE/481J2V5O4HrUwDtHi0Hs=;
	b=tN1l/JHHCioKmbAccfI1VPn6VlaoS/6f1jF3fWQKSKuPg88Dw8aDf0DTPo/ewW7Bt+9p
	 IZThmRRsbTR6BoFhXTQIVN2ddiuIpWDCJgopxloS6kiwt3nH7qtyrOOkhANKquR2UGbdU
	 Ow8Z/+Iy1Mv3WPmwn33cwY4dKqC1y5RkRifkVSR5REv2J5hhQt4br7KbFXUN5I3oTeX/G
	 ccmh1UvSiKoLVVJpehzV1qoWfQ3TOYJK9PEVX4RlGe2eQPaJXq8raFPhrLvjNGihR5woB
	 Q2+tIAapChdzcsPRYhCBlEhgiGL2pO8uC1Nkq2Ei+zTDo81P7HC5VnspqdJnBZ8ScmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vN9xrtXo;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C09EC606A6A2
	for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 11:36:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C09EC606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vN9xrtXo
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-865e37abe77so452089a34.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 03:36:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797939393; x=1798544193; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zbRzzVRe+O2OAFw5OeaCuE/481J2V5O4HrUwDtHi0Hs=;
        b=vN9xrtXoAaI3yjo6VotLeOxpBel5DzMXaOM8+o+936CH8xXLr4fwmpxEvtqRc+gE6X
         7Kl+988/a7ZknYG/xrNDxJaIOXEc1EMFS39gFfB++kdEMWpRMEy8WQYc8kZQFVoGblYA
         TbbhZiLgey8O86INVtFXhx+uD+0LJ/IanpufCvAQlF0tWekr2rkW2sBYCxdZwpjUyx86
         N26av2TdcvLYeQuGqYnWzR8ik5/EC6fhQpu4JTIELL2kx8nzhE99L4CR6n0+vRYuvjR7
         1L8563WiMgz8r/Ma+p31PEidphGEOVvEN7HSRFNte5XWN/ycGxN/LY4p6ftkIHwCI5fO
         PRxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939393; x=1798544193;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zbRzzVRe+O2OAFw5OeaCuE/481J2V5O4HrUwDtHi0Hs=;
        b=z3+kxaFcWaf3FO43S1P+6wh6H9WdhQS3I4P2ePNfo0G/PpzcwBCJsBryL3eR7JrNQq
         LY4IyJegRieDhAdZ8eO0kCJT0Ka7g1MkYTGXI4CvHdpbo0yKWLJBZvcN88+HnAmAdUFA
         /Ln4PqOWjB6NbwbCkYoTkJNyR15ae3W2qkODlGVDqjM7XKu/Yc9+VyG+64FVnm31rD5W
         mHgFStE9n3iGVaQWnxCgtaYOAZvRHMyEV1Y52IhELcA5g1qTvy2Rt8C1T7E/5BGT/6cK
         Vtz/m0YIpIq8ZuafxS0DZMkfST2iPmj33EKaB/blHOO0Z7yE+T5hzdk2W4TI3rIXgNuq
         Sahw==
X-Gm-Message-State: AB4q+uGrr09CCfE8u4cINzYz86DKXHO5+eNwrfh+Gpx/y9mqlaFBW2fL
	bX8bSsu8KPVt2YQDdm8FN9xmyC6gb2ru/OldbiGbLrE+6RZaMTZ7Kg5gTXcjiw==
X-Gm-Gg: AZFdTZcN0rRtfEiFpCPg9NXIk5/EnChbnkB6T0G/+WTY4KxsB117lsUxqLFZJvFo6LO
	SHAfmnR3Q0SK3ZpY3NFBZSEFuuzqWoE+2ipvamfv2Z/+jmbCewHM1ihwZjSd1utidhLxY4wHOed
	WZmQS74RQhdictgsqdJQU6JcRrYLVbxkWbSmzMFpNwj+Gwj+dBQ+qKJ+EhsMrCZAoAS3AQURHv9
	LTJuieeUADh3eGBEo+PZKMvc6sskLCj6mMrf+qWlVT4J/gQeVTBZpNhMiNKe9M44YeKVCaEy+Zy
	OanZryfIfopOA0Dony2LM5rgrT+evXUWLoOKNIfsL44qKX5jgVSWKcslFAWcHOEZMgrNHrVz5wM
	1u8wq5QpwtEXcEYMagKgjkH7IHOkO554iojQ47cDHGDmLc6oAxH5kFUACfOAA65H3eKCcC3q1Nw
	fYUrQRzubpmV/2fKwn/YE9W6SXeR9rOakQVSw6ARbliQV8cb6rXbuWLZlQGq7cb2vLVpFLCgJDu
	YpwFS9lKBx+El0H+xU/Zzc75THlNmA0FRqKF4dXwndJ71qu5D2nKUv7X7ArnLcymYShPTdPIxuJ
	7PCmEnnGIQ==
X-Received: by 2002:a05:6830:c:b0:866:8449:8175 with SMTP id 46e09a7af769-8668449847amr930175a34.27.1797939392628;
        Tue, 22 Dec 2026 03:36:32 -0800 (PST)
Received: from [172.17.0.2] ([40.124.249.216])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665745946fsm9036413a34.14.2026.12.22.03.36.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:36:32 -0800 (PST)
Message-ID: <6b2a60c0.a1924557.54f7a.403e@mx.google.com>
Date: Tue, 22 Dec 2026 03:36:32 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3625527745167099635=="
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
To: linux-bluetooth@vger.kernel.org, msingh2127@gmail.com
Subject: RE: Bluetooth: btrtl: Add RTL8822ES (UART) support
In-Reply-To: <20261222-rtl8822es-bt-v1-1-106cae069e73@gmail.com>
References: <20261222-rtl8822es-bt-v1-1-106cae069e73@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3625527745167099635==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1251122/

---Test result---

Test Summary:
CheckPatch                    PASS      1.03 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.11 seconds
GitLint                       PASS      0.57 seconds
SubjectPrefix                 FAIL      0.20 seconds
BuildKernel                   PASS      19.71 seconds
CheckAllWarning               PASS      22.88 seconds
CheckSparse                   PASS      23.79 seconds
BuildKernel32                 PASS      19.17 seconds
CheckKernelLLVM               PASS      20.00 seconds
TestRunnerSetup               PASS      445.70 seconds
TestRunner_l2cap-tester       PASS      15.40 seconds
TestRunner_iso-tester         PASS      12.60 seconds
TestRunner_bnep-tester        PASS      2.77 seconds
TestRunner_mgmt-tester        PASS      82.93 seconds
TestRunner_rfcomm-tester      PASS      4.07 seconds
TestRunner_sco-tester         PASS      4.96 seconds
TestRunner_ioctl-tester       PASS      4.12 seconds
TestRunner_mesh-tester        PASS      4.04 seconds
TestRunner_smp-tester         PASS      3.94 seconds
TestRunner_userchan-tester    PASS      2.82 seconds
TestRunner_6lowpan-tester     PASS      4.00 seconds
IncrementalBuild              PASS      19.31 seconds

Details
##############################
Test: SubjectPrefix - FAIL
Desc: Check subject contains "Bluetooth" prefix
Output:
"Bluetooth: " prefix is not specified in the subject


https://github.com/bluez/bluetooth-next/pull/1430

---
Regards,
Linux Bluetooth


--===============3625527745167099635==--
