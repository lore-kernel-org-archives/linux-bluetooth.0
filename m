Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646387;
	b=4eSTjKiIsN2+6CB3bZgS6RQN7bgQ8zG+T2Rz92AJs9NSZpL45oWO2JHKGtHunbt4LD6/
	 KpiRZgITtlqgdZyAK0lK6L0ZXpBV6S6wlnqW9Z9Dqi+SDb/taPJUZpr0fEpsgfnLK2T5r
	 GAYgnnkCRHuGUGmrk89Q1T7k0AAR/cL2oea16i57KIuP/k4fCIzbb4tQjcw6ldZFd1Llc
	 3GZMg1nkk2y8GEXV/S7FQARGLUrIjbA42RfyTWC2vapoDlJc3a8YoWwj3F74dxiz6iUyx
	 myHipZjCKaqlL6l13UldjJLQMHTSV0mQue0UFyZvBR0OKNmLPpDNTECHMS9Qd98mzew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=3YtDo2wTHGLBvTE2Y7ydu/wim+lm2A1oqP+0hfcwWoI=;
	b=mt/o665zb/BecwF89WPdwW9nfyHo7rVPjkwUqUxAk+DP0ZB4C8FkaUjcf7HBdCeyfLgE
	 M14j9bWPFcLvNMu4dT1ic3z4zVrr/aECRDtUgJLM65gIcywZPwKdt1jw7SWBB9A01cXgA
	 pwmQCtg7FihYOoUewYqOwvMeGIFjsU66uQ2rsP/ObU9/Vn8aOC4yh4xSyqXdUbLamHK9k
	 YHWeMQvm5QIx6Zujxk3Ls0pCSkGBvEomLHJfazP3JDZw6/mbmQO2xzvkp+SQpEt38kEp8
	 UIdhMIeRKqfzLgRwUISg5mXCmHrOBOzvK2o16tKhZ4cidp9k17CLQoSPx1T9jKQqRmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wznq5YQe;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE945606A31F
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 15:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE945606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wznq5YQe
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a2a394335so9696185eec.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 07:59:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798646386; x=1799251186; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3YtDo2wTHGLBvTE2Y7ydu/wim+lm2A1oqP+0hfcwWoI=;
        b=Wznq5YQeoIsDPxOnq46rFzx5sBqvnlRkvEX3ZTP7gSLKB7lik7neG5YGDbKQ7VB+Kj
         Sa0Cep1xWMt0z7nMx76S6vPdOtUEvtzo8Af3rrnoZLCmR0CGtyoDTgaVUB/Pt3m6Lcqm
         ENolUK22MK57nbaSajLXS2AqpOZ7eg7ocu2z/uD/3o6YIa22d8DLwwJl9gMSO6/+yfWr
         KfvtKPMhye96dEyvGQkicO2/qnOg7Kqsub0N7TeWlHGlEexGxbfcXZnorSvKzFZm1SJx
         QSHAbxIvANzOywvMyhppF9KcKEsPsyNK22HutwlZy6ez5VUBqXk9FrF8D0dEzDZwKlK0
         oXdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646386; x=1799251186;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3YtDo2wTHGLBvTE2Y7ydu/wim+lm2A1oqP+0hfcwWoI=;
        b=kHWyZU1VcD5enRUx9Tjp8z9mYj+T1W7a24MvdjxNTAjxjJyqw3T80CzgNYKMcFwEGs
         eDc+v+OzVeWmw9B6PQZmet1sk9ybbL4+7/irHa+efzP6C5dSdbrD71a70hGyWAeZ6kJ8
         +RBZMgHbGSnEuz2oBcVFfIFsp1cGIzJ9wvMhLskbcAbb7nR8FFrrLwgicy3+CrSx8sdW
         EeBpyKT7k6ajL+shOBX1RLNppPvCUEHGAkGSAPQ+Y/eoSXmhdd2TiukYAN/oHqTCXTSK
         JR1MiRDzn7Rzrr7dVLzlHPpKNlkpnaygfbC3kuoprJvBu/4F300fFz/Jpe931tE/W9XD
         Qy6g==
X-Gm-Message-State: AB4q+uG04YEL/fY4IR7UIyCg4UsDJ1xGSKFbHTdqS2aPHlbS5BwRtI+k
	9C7RPPdKSEXtwqVXBZwK5PFvMkf2vRu4faHd8uy+rbmJ9qSS/fuerM3+lQk68w==
X-Gm-Gg: AZFdTZcVX5A404MiaKLENu9zpB4f+AgeFvVH8H1QNGA1YNYJmXxdDvdwE5ohoA4zCHR
	MOBDPv/sFSldpQJQ+pjS1WxArsNchSsv9FrJgsnz721greyGcyzLDB8wzNQMnkWgSnsyTqH0x/E
	0km2jV97uvUii8HHBwDrCpItFY+0KzKWWuq7NC9/47Rtgs8/YzRjlYdDSUEDBCzB3vGnjCDboF5
	1Z3NcG1s7EN7g97rZ6ZPrcD6HCbnJC3uVjtmMLVZ9GFFlM20ygEcgtjlu5oZse3QSYVbQ/zsuft
	REYTnlotmOkeGN5LLj2Sz7d0siDmVWXuXbmr3hroOIa5Xmv8x4aGrCgrsvL6ov7Zz75+tX2a3eC
	2KF9lHM2Ke0fXkGf6JbH7VHESHg3JroqzXMQeObzwfA/FATgl0gXy/SUdrJ9KjNpmsHzRSDrcRm
	d0K2i9fzDkxYe2TKWwdjrfvbdUYw8s4kh4CqMcP/l/TuNBb+WQGudA2aLRxlNP0ZWiwxlfSaqZ3
	tE3RV565jh/tlNG1DOc9fMlffYS7Luiqim/Rwh5p4XvkQ0+AacJRq/4iHAqfLPUeg1ZkbcJ6Tn9
	qaSwhk/i
X-Received: by 2002:a05:7300:3241:b0:386:c960:278 with SMTP id 5a478bee46e88-38b182ab6e1mr40702982eec.17.1798646385732;
        Wed, 30 Dec 2026 07:59:45 -0800 (PST)
Received: from [172.17.0.2] ([172.182.196.50])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm88687410eec.15.2026.12.30.07.59.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:59:45 -0800 (PST)
Message-ID: <6b352a71.c5aca0da.1c974b.5da2@mx.google.com>
Date: Wed, 30 Dec 2026 07:59:45 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2267768465845302360=="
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
To: linux-bluetooth@vger.kernel.org, ddpasa@proton.me
Subject: RE: [BlueZ] a2dp: Fix silent playback on dual-role Bluetooth devices
In-Reply-To: <YY34FE-GAA6ctlRsvzgulObgMlqKn6XmC_kOiafSFUC2FnOpHinS6o-6fFCuJUBP4HMNiAok8ZQZFBTbsQRAGpgBZLv-LPNBwuBvthAd45E=@proton.me>
References: <YY34FE-GAA6ctlRsvzgulObgMlqKn6XmC_kOiafSFUC2FnOpHinS6o-6fFCuJUBP4HMNiAok8ZQZFBTbsQRAGpgBZLv-LPNBwuBvthAd45E=@proton.me>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2267768465845302360==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1257075/

---Test result---

Test Summary:
CheckPatch                    PASS      0.40 seconds
GitLint                       PASS      0.24 seconds
BuildEll                      PASS      20.54 seconds
BluezMake                     PASS      315.15 seconds
MakeCheck                     PASS      3.31 seconds
MakeDistcheck                 PASS      150.52 seconds
CheckValgrind                 PASS      162.52 seconds
CheckSmatch                   PASS      326.60 seconds
bluezmakeextell               PASS      102.48 seconds
TestFunctional                PASS      1904.95 seconds
IncrementalBuild              PASS      324.78 seconds
ScanBuild                     PASS      1247.68 seconds



https://github.com/bluez/bluez/pull/3118

---
Regards,
Linux Bluetooth


--===============2267768465845302360==--
