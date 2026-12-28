Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798477937;
	b=Ruy/PNRGjMN6c9LUSGCM9ctY6hCUJcwAuPKlvKo129LdnGlJM8Y0AB1g1SXcie0GYHTT
	 ghC5fQqavOVWVQUElu43YvC7pLpivT6OP6hI+e2iq0lps+B6JohbZiIelISZhe1/K8WcE
	 jJhjHWBQeVupgtDYRfEOyS2x2ifO9L3z3UOvWT4RWsoCSchUdYG+gAuHLocASCVQtp5pV
	 iW5CpF04REZOlYfx+LhPb0nMIVR6msYYK1z6jeYFwVN1NX4TSxey/do1ST8OqaEAWq9kC
	 dCogSbRv1BWFSGgk9uxrfQmBvBqTiiNcXxhKRFqMgGJ4YRRzxmvBiWItuYv2Dgkvglg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=P5BGHOachELyWU4h/Q6rk5gb80mlUd0FS0EyYfhKrCg=;
	b=kdrLJz28h+HyW66CKFHU4U4wh3SBcH6qdj6fLr2vt20j4l068eeb9+RtnTn+4eMleaNB
	 ALvpOvRARdfpRv2KEODLFXxzM3/93OWRl6kpZ9gM992mI671DgEoVPzd/4qxMcmp5SPDP
	 X54Bj3G8723ZaH7LoyZp6/iLQdBAz7KyFr5SIrSmgnI5q8vY02yNVp1QqakyKuPwdf6c7
	 ApDoxG24k6vf1g+Li4ZjRax2DWIUCsQRS/IC3Il7nA0pdGqrQTwQ0fIUe9qdFe7Tkucs6
	 i2N82d7PHECSsJLpBPDnTELfw0f2bK+RIqKPoAhQBX7ryp+FzJCQWVim/YAOhDpVlSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mo4g8cta;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E93F2606A31F
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 17:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E93F2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mo4g8cta
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-515e9ea9af1so3429212fac.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 09:12:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798477936; cv=none;
        d=google.com; s=arc-20260327;
        b=d0/USjeOkiQXW/HAmcAvoNAMCQELjM/YetbgA2QVcgW1xmv3tkeTGYNTIEFQ0UlHIG
         F4G4RjT5Lu43KOcOyNyA3bDe3VTvRZCsVhgOymcwjyDoIJ2gKSK9vALnIBnV4Wu2EHlx
         UlB/VWrm36FLh2baHwkbP3qCjMePj6pRWjHTpEVwaIJusp4Ahrh0RB5gPa6W/rfmCVE5
         6KOQRV+qRSBooHLghplJ2weZJWmeZnhYqkk4PjsdhLda/l2nae8OvFgzvMpCCM/gdj+b
         bI4hL47FPNpIAIZ4elkn7k+nvwDFwQWOzVt3BmHT70eW+adfTWRs5BUolKVXE29B/DEf
         ujvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=P5BGHOachELyWU4h/Q6rk5gb80mlUd0FS0EyYfhKrCg=;
        fh=Tw/Ui3v8fgB+bB4ILo5fH92iv5WU37n/yqrAskPegdE=;
        b=mHvQysb6Xw9ZJ3pNpCfr7yY8E+RGOLkdMcqiryUsOQimNU7t/R1/XIAd8TnNmv+z6E
         tuk2XmP5OpnJtsWluyCHcnvnvNKwfG+xKq0rLeMSgGWorHL1aMLQHcUKCQ/WNyq/OESP
         cGsNjJ62mU7ibAgvRF8FcOhqFecghtIyirF3+tHR5aNavPKM3rqJodMIXks4sZBKoLnd
         MYOHAOkZiR3ruKS61FUsQ12bCo476nfip+QdVaP/SCB50bC0xgqCvDpkurXS3wOYSqaR
         av0rWMHflC4o1BYhRUSvXqOA6PB3Q9LLb31FWtt6XY2KMqzMrMxukeoUDrt2+KXPwHGD
         iXnw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798477936; x=1799082736; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P5BGHOachELyWU4h/Q6rk5gb80mlUd0FS0EyYfhKrCg=;
        b=mo4g8ctaR7rDy+vjsSHsfwnH14CBXUBcKo6pgpCG5sI7EyogYdftuEsTy36f3i1w/l
         jcJ9DGTbM7r+lwaJY2QUTQU8ACQwk3x0UvWJqGYllgMJbXb2z+PQFMiBatAGH0JSV3TQ
         SIiOADZ9Hq/99qXpc0j5TNrUdz+cesZ+wk3Va/S/cl21sssLue9USRm5QoGNNu3kH2JR
         eyhNBo46wrmz5zGseBmzK5vvkmykOpqJ4TPHlbeXc00y4Zd9BUBw5BFf2SExQOqUnoPt
         /D0h3IXTa0X7M8NCiR12zjl+BnbeJQ/o8a+adR4lhjPEfdg4uRPyeSTPfKkkihSjCVk3
         1u8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798477936; x=1799082736;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=P5BGHOachELyWU4h/Q6rk5gb80mlUd0FS0EyYfhKrCg=;
        b=Vqb2ngwXaLiidD3df7oQrc+nwSBWsbn7L9Z0Z6cEdWe5nVJlt82RqMtFqsUqlJn+qr
         t1M5lV8+oxvbB8msC2HEjsHWvLogLzJpKmA3DaIsVHYkupUc0+j2kalNb4nFJ5/EmfbQ
         XhJEyk1GKmecnWsC6gXeLsmf3cVEjUaW0zU1hiIno2fx9X6zpCmPHHDXnI8D9WjuJd1j
         WtOk6WzpBD9xUE3jRicAmWNcHEwUKvnjDQCr+kPnL/QxI7nu076hxUAsK7h8beIRVWBc
         TIyNAfJ5w4ErkICFbJoqqxZhSAmZXLvamZdYaDQOHFX+SE2JUfB2JxOdUKdjSeoP7UmR
         ynsQ==
X-Gm-Message-State: AB4q+uFqNbl30yFzjGbJAjpeLmlP6Tkhcc/MuA+34+d38Sc51rRyRQvP
	lnpQg9Qdq4w5Zyya2xTVFmSSPFvmO5mHZf86pcdOacsIyUPq3SveTRJIp9Aca+PDHS89ypB9D98
	3KulmI0y1/GEDKa4zJS4ikwiYxrl+zopLGLxt1BHgoz2Y
X-Gm-Gg: AZFdTZeOT7B3ayzX/GdxsDeh7uiD//abdmqHkYYgtYtdxUML3c6m5GtATQilAq8hA9S
	MbsE6P8Hi/KsDBkfnAq2BK7Ece6I9AWwYHM14bTrynFLy1mVFqR+SlALJDvnNY3cLZs+FQl5m1j
	UpSu1Xm5hQywfB2szga0lQlp6ySL4jqmA8VjXTUPPnk+7aBxU+DKPsgHUjuekaZ+rDCHBoGm8Bm
	3aFQL9LP3zlOcJnsyRVXK5pSM/ESerI7XrJR98sjfQj93c2RsLIZMTjA9+4R8nd3fWAbfNkYDP4
	BFEwo5M/qesSPEYFh70f0+ZcTIXHQVIukqinJryogR9ekRtbw8ZXfFG0cuYvuR3g1bfr8AsMCX8
	JbKAnHtEh8If3sVjGKozFvody3rTEGRh4cINNxW+hfSv4STg3miowjw0nqMJ0rQB5psHE+XhkYT
	Uf+LpDZ7JyUSIblNqNvJqYVkrWdUdVfBY0gTHgcYvSySxH7eZ95z66TQ==
X-Received: by 2002:a05:6808:1a0e:b0:594:5a91:6fd1 with SMTP id
 5614622812f47-5945a9171ddmr2575983b6e.46.1798477935764; Mon, 28 Dec 2026
 09:12:15 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Kazem Firouzmandi <kazem.firouzmandi@gmail.com>
Date: Mon, 28 Dec 2026 20:41:40 +0330
X-Gm-Features: Aa3M54qnHJiQVp9dv8v5AN5AE4ec3TbOJLIlAK-zFvHqOYCPQNbY4tpar3P29AA
Message-ID: <CAMuMMboRk+6VRT41nJEcZnR4-6iwhJzxXsZQS=AdLFPybWzP=Q@mail.gmail.com>
Subject: [PATCH] Bluetooth: hci: Ignore the sync handle on a failed PA transfer
To: linux-bluetooth@vger.kernel.org
Cc: Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Content-Type: text/plain; charset="UTF-8"

When a Periodic Advertising Sync Transfer (PAST) fails, the host
must ignore Sync_Handle (Bluetooth Core Specification, Vol 4,
Part E, Sec 7.7.65.24).

hci_le_past_received_evt() stores the invalid handle on the pending
PA connection and, if processing is deferred, on the new PA connection.
Rejecting a failed transfer can also terminate an unrelated sync if
the controller reports its handle in the event.

Guard both assignments and the termination request with a status
check, as for direct PA synchronization. Keep the existing failure
notification to ISO.

Fixes: 33b2835f0b7e ("Bluetooth: HCI: Add initial support for PAST")
Signed-off-by: Kazem Firouzmandi <kazem.firouzmandi@gmail.com>
---
 net/bluetooth/hci_event.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 31cbb4031..362819b99 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -6830,13 +6830,15 @@ static void hci_le_past_received_evt(struct
hci_dev *hdev, void *data,
                goto unlock;
        }

-       conn->sync_handle = le16_to_cpu(ev->sync_handle);
+       if (!ev->status)
+               conn->sync_handle = le16_to_cpu(ev->sync_handle);
        conn->sid = HCI_SID_INVALID;

        mask |= hci_proto_connect_ind(hdev, &ev->bdaddr, PA_LINK,
                                      &flags);
        if (!(mask & HCI_LM_ACCEPT)) {
-               hci_le_pa_term_sync(hdev, ev->sync_handle);
+               if (!ev->status)
+                       hci_le_pa_term_sync(hdev, ev->sync_handle);
                goto unlock;
        }

@@ -6850,7 +6852,8 @@ static void hci_le_past_received_evt(struct
hci_dev *hdev, void *data,
        if (IS_ERR(pa_sync))
                goto unlock;

-       pa_sync->sync_handle = le16_to_cpu(ev->sync_handle);
+       if (!ev->status)
+               pa_sync->sync_handle = le16_to_cpu(ev->sync_handle);

        if (ev->status) {
                set_bit(HCI_CONN_PA_SYNC_FAILED, pa_sync->flags);

base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
--
2.98.0
