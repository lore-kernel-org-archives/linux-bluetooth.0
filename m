Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797104284;
	b=evWbhneAQGIkcRp3SkZKMgL5/0kvOJB2P+d7Bb/LVmsnysY52AWZAz2EAq65p99pvRu+
	 QtzgPdZRiiPpmFwt1RC9R4NparttqdIcjJw0MimfzpjReguYjqo9pyEjSgV6SovcZgkzP
	 hGlICoKHxnb3h1HR36D4YJC39gE3NhbRSx9QZoz8phM7To5NQYiBjMGycquqhrNZgdAMR
	 3LvIAsLf/wZAWs8SGA2f44D+cVoR+Yph0J4HCkl2UHnMwXqaGtYtU7+QgzkFHySq4aY8z
	 mvQeieHKHzwfFt/UUakT+eqZiBdOGV5uLOyADd4ZbTwScCVtTHzwyceEeqOJ/y5ejbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797104284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=xmLKg914NlvSxIReakJSQ4sIfxicB2TPHfrAdBkMltQ=;
	b=JSFFfVfjcRNkfx8EFvJb0V2gKkL7bsZ06cIJMSCnAvPTWzcxBrLxoa/ngg4MHqztznfc
	 43GyijpXRHg6u5xzn5X/RX+tuyyGLarKVBqg/jL1+v/6kpn0iCpmQ+fcqFZuai89ZFly5
	 z8hU2CBmXRlVKbtM7HPVwihJ6ulJbA0QyOxuRtnSvfl9q8XLooxN+3qfkI/CWvI5l2H1T
	 +k0yvL1uPqlw6dl63b8HkDAip01QE6BJaXPyiYbvnOyVIhVqsFX+57kwevwbhJafAYmr0
	 8ST3nol4bfe/IIvb3Se1/hyrqJcLUgzLSV/p3Ohax+XiRMWU/jr1UCQVf8S2m6gcB0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iobQkeM7;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C812606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 19:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C812606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iobQkeM7
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71b7b706946so808472eaf.3
        for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 11:38:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797104283; x=1797709083; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xmLKg914NlvSxIReakJSQ4sIfxicB2TPHfrAdBkMltQ=;
        b=iobQkeM7LFM4kvxu96xocuIYuHDp3V9Q0FOw2tOC/X5ishHt7EabMW8rlMoOE58p/g
         qmm0eUob8197WID3Kim95QWCKxCMTTxSVR1mxP1Xw/XvO//HbZneSZrYtVAVEGsLeb2C
         40gNSvzNnAfGV1x961kySbQzdkphvGuUonl4hrkFwchgNJUE+GmT34Lm5xl5ut9Q6QRv
         QigAVCAJmaLCf8tZX7L/OyAvxJSIu6C3JIz2DNrBmiEY9/kJ0ywHG8f65vIOelCVuiAj
         9GBQ1clPqfr96oOWSwQgcEIQVyVaB/ZexiWmUK5tyxqKSN2YurQU8jkQWq75wsQJ+fkL
         bFuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797104283; x=1797709083;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xmLKg914NlvSxIReakJSQ4sIfxicB2TPHfrAdBkMltQ=;
        b=wzkpDhbNrH1PtF2i0gw3X9F5hE2bY6lZmC/yEUX4hsBpFG4sGSIpHsAWmraS5uJb+V
         URgLZnSsNuyPGk3rUm1KbP/Hv9BD7gU69Ol2a8Ex2olfp0ds7f+y3ccxh6XctzHoV6Mi
         BQ0263bHTRscdFQZ0jhnfVnPTmiSFT7kane5630vUs8hiI08pVf24SBsv08Bh08fIp7S
         TFyOV+HZAv1URv7qKw0htbHr8AXMuAQoKd+p9eXLZOM0ojC8YPufPwoIH1QBWEbkkFll
         FerDJ3oQbcFPbKXACHN/tYbiUq0PVmtd+6t7ftta/ZBV7uvm+hTbhYEMYBmtvyoJNmbJ
         ubuw==
X-Gm-Message-State: APuU4Z++9Lm8zm35vp+HG5QIQJ1cnbKXqyuE6bn2i+aJsoV93UYR7gg/
	6mm4vnMP5o6J/VqD9uNbWnQW4GoqaXPcg4NI+jB6N5C701ooMJgC05SCd/7zwQ==
X-Gm-Gg: AZFdTZeWnjkPXGg0Gwtv8EcCELCnfznEtZeQVJSWZq+OBnAL4ZBd1P0OgZ7TjoQGAiG
	EEyJx2KgSfLO28mOwb9oa7eTsf3LA2O7TdiCmXsrWsYr1846TMsYbLHYGHX3ufwlcG2M9DnSMNk
	+GfespFcOliLS88d2prwf0sUYbZN5bOqF+SKzApS4TL7RVokoXGSPLRkfdVJoteYJYzglomOTAX
	UGuCg4RL/rmHW2Kl0nVvZk1f5wxbzg14yFVbQ9Xa9qoXZdOGmN+O7GWybtgb9drdX/NfFY/52ky
	muZkdH3ohSn2t79itX4RzFKbqDGxNK67imsweTsaPTVQtZcQ7yCgvm+jKz6ODV85fm9xgMMt046
	u0qnBWCkrxrKhN7egQExjGVep5L4x25WN/lVveHYafws6Y/IQl5w1XUa7T2C8wNh0K01jIPEsLm
	0MQN9xWr8eq9CAoXLhvGPIqr7xKNRkAvabjUbSFRpT3CWO81gbQiYC0KIGQSNisUh/MzWXC6sy5
	W10BURAB42stSCanHHsCP7fC037uHox77RsVOQgYpSsW9kQaTTQscOwoxIs9yX+aXqHdv39Gqgd
	3UYtt5e0kQ==
X-Received: by 2002:a05:6820:628:b0:71b:82fc:ad97 with SMTP id 006d021491bc7-71c623ca455mr1978727eaf.54.1797104283419;
        Sat, 12 Dec 2026 11:38:03 -0800 (PST)
Received: from [172.17.0.2] ([52.173.178.217])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dc8b301sm2544722eaf.13.2026.12.12.11.38.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 11:38:02 -0800 (PST)
Message-ID: <6b1da29a.2c40c621.d1aac.44d4@mx.google.com>
Date: Sat, 12 Dec 2026 11:38:02 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7660655533841282660=="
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
To: linux-bluetooth@vger.kernel.org, yuanfuxie@stu.pku.edu.cn
Subject: RE: Bluetooth: btnxpuart: set up power save before registering the HCI device
In-Reply-To: <20261212041846.2913522-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212041846.2913522-1-yuanfuxie@stu.pku.edu.cn>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7660655533841282660==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1240688/

---Test result---

Test Summary:
CheckPatch                    PASS      0.69 seconds
VerifyFixes                   PASS      0.09 seconds
VerifySignedoff               PASS      0.10 seconds
GitLint                       PASS      0.28 seconds
SubjectPrefix                 PASS      0.09 seconds
BuildKernel                   PASS      31.68 seconds
CheckAllWarning               PASS      35.82 seconds
CheckSparse                   PASS      37.62 seconds
BuildKernel32                 PASS      31.21 seconds
CheckKernelLLVM               PASS      34.52 seconds
TestRunnerSetup               PASS      748.93 seconds
IncrementalBuild              PASS      29.13 seconds



https://github.com/bluez/bluetooth-next/pull/1356

---
Regards,
Linux Bluetooth


--===============7660655533841282660==--
