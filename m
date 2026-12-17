Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524260;
	b=vz+AXl2WNqpCY8DkM9lzQ9OPd/7poYqsSDl4zEpF2IeMul7rPg4NOW1/SdPGHbsMVELQ
	 ID/9vH/g+8wXedF8Oh1QvKRKCP70QZJkcLOCNIk6Bd8VhldaBw6qnXVewGpLIz4kYMK7U
	 AioFJGZUZh4tucRk2oxzJTbLafDeGTDY5PJwKFxK0SDtjtg/W3hpvUpc4wJ1AdnPNL36z
	 BL5yq0RtscpgkTqk8pYfgjP3Tdh03my5GtMOBfWTT/SX7X9yTZKG4irbW4Edx2AyGt8GN
	 9Qk/BN5g2cXOvHleLNtiPOitR73XR9Xlhxu6tN9nNIk5dezSZqU4PAVvlHmp91dxccw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AM9jjJn13YS3ccRpXWL0BmSYFlAMOBnWp5t2RpSrqqQ=;
	b=vNby6RVIv1+TmoGFX74JY0rIfRwU4UjFclAeWhYHf6QmUNF/yAHFQguM7uL1QPLitBEd
	 yR6MUw6aBu1k9uXaS1lFFSbKcTMl67zZSKFS9+LNFCJG4pnnO2Lbvo+A2IRc87lxi8eJR
	 17Hx6iKL6nD1ETdEg1QqQxIeV4ffCyRjjp69oFdtlHaEWmLHsiZ87Ja9l+B8ud0n6KNt2
	 4FwC6LRsmP+7HMvrE8gtitsHfp0/FLQ34NUZVS8APerGuywzoLlYnNStpCnNMNiENgmvZ
	 VgIEKDA+CBN3Q0inkaJsbRFuVSqU2BqIs0eLvVyKLWsOoAGtDAXFgxil6k1ahziBg6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o9CzxDwR;
	arc=none smtp.remote-ip=209.85.222.43
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A33606A32F
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 16:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1A33606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o9CzxDwR
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-99e0082c434so209629241.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 08:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797524259; x=1798129059; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AM9jjJn13YS3ccRpXWL0BmSYFlAMOBnWp5t2RpSrqqQ=;
        b=o9CzxDwRs3SDTlBfm2FMBHxXl5ekcY5i9m7I5HikwfAc57k+QjT6BmysE1uM+l+3b1
         qVCFNqQygCoouQnvNOlg0zA0W1vErTnFtKATqyjC46zS3pq3AE/meLHkhzpC19vXdL1W
         fuulFqZfPu+Df9D4dM5wQ+auMc4kWUV4s7PCReFVfD6XUlyRQvGsVrivFWdHHt3oecr0
         vGgb4SOO/AXjX18uLOENGOOBcDsh0Zvz5st503nR91wte4Qt2oKwzfrY0BS8j+vPY0nb
         Nsj3GiwkrAvW0pNM5vtQIf8fWuBQS1vwvescz5ZkB/P0DUbYz4rQVs1QBXOy0ww39XGZ
         i1hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524259; x=1798129059;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AM9jjJn13YS3ccRpXWL0BmSYFlAMOBnWp5t2RpSrqqQ=;
        b=fprbmsEc1MsLwUp2u8lEASwlzN+SFnUjvAOX5K87qfWbZIGqdUAlSD0lEsinap89Sx
         /4TecDUJ4OIoZhKbk8TcLaGmi60SC8owBl4X2RCA6m9MSMHSmTVwqqlCh1dQkhMEpSrT
         7yvnRCb+JrXlHFA9Ewp45zyDw4t7SadwM4i7SOa/4WyA/fvHuo5As+xk74SxIq3aQfF3
         QjsANMuj7TExaB77IOYfDz/11Rdi9Bz0PHfFdEVw/OfR/EdIhTBzK2AKyJvDG3PodT+z
         bpdsAlQKNpnJ5ogZkwcFB60DKzvAQGM6mbCuuvxiRW4hGQp0kJDVFSreazoiEBbkH4Xu
         Pr1Q==
X-Gm-Message-State: AB4q+uHQwi3VaXwH4fZlyEHsDwEMRbVjxR4Y/rHuYorJgrxNHBh+eEOk
	neQ5jhHNXj4IVw/zchhDnhy3cN7jHGRF0TCRYfe7NUQI3B3ag2B3JNj5tSsGxsG6UTE=
X-Gm-Gg: AZFdTZeZaVLqSMv4N1EStQ2PFrOzN1jjrC79UNxmfm8rt0o4xtTTNX3/PW3rNUag0Fu
	twu71qMKUI+AOTK7tUIB1KMM+k0sb8mGgAythjO7k+zjqMYk1qEZwNskyUDrztzIzBelkyTMnKU
	50B1tQAa+lVn/0S6quyNSQBs52SM2oTqgsy0QP+taaJQXF3I72So/IKMdv0YVVm6akOVlIQJTxN
	nWKMfVlawavY8NndrJ9gN6CPUgvyEB1F1K6c0FrV4XPzEHvXVa3xYiwzzA61OJ99/gbKdfBkehT
	3o8E6AkGT/5rJ3FBRfYjc9HBRmGhAmo0sY3CPXi7HiEP3RrD103bagQDqEzQFcYbo01Hoz96C+p
	q9bEwfXeZHDaJwhIUSDg8CihF6XiuKJ0FptXRBkA2Lu6oda/2myaRobp9Yg6Ml2gWY4huj1iqp7
	N5/a0cjXnVjp+/MZJbA4ASIkOmRDHbX+SKSo2NrqPSDJdqvGLRN8MonuajpAmp3WbmxOE4CrUan
	uHSUePsf7HQTmEVwEOSsWtAx+q8Ij7Pey9tRTPkwfxoh7w4JEmgQ0hWwtEzBV76VeatWSASV9I3
	jGk8HsG/KYK+/k5KrgjH5iiDfYALfA2efMRdMG9XQHmyakX5Jnj1PkAyzE/j51Nu0rLMbMjUkS0
	P7ZxZrjF7gyl0w9okDurwLOmXIcT+dykhWVljbap77bCTV4xs+6NGwsiV+0alxnpna0PhTBrOtk
	6W
X-Received: by 2002:a05:6122:6b81:20b0:5ec:d751:a18e with SMTP id 71dfb90a1353d-5f1bfbace2bmr880131e0c.19.1797524258625;
        Thu, 17 Dec 2026 08:17:38 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1b42d38ecsm1374115e0c.5.2026.12.17.08.17.37
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:17:38 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v4 0/1] Bluetooth: Fix discoverable timeout handling
Date: Thu, 17 Dec 2026 11:17:28 -0500
Message-ID: <20261217161729.753473-1-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

Expire timed discoverability before the controller goes to sleep so
that the controller and MGMT agree on the discoverable state after
resume. General discoverability without a timeout survives suspend.

The two legacy advertising fixes from v2 are in bluetooth-next. This
revision contains only the MGMT patch.

Built an x86-64 kernel and ran the companion BlueZ mgmt-tester under
QEMU. All three selections passed: 23 tests matching "discover", 6
starting with "Resume" and 9 starting with "Multi Ext Advertising".
A separate harness with mocked controller operations exercised address
updates, resume ordering and failed mode changes. All 13 cases passed
on v4, compared with 6 on v3.

---
Changes since v3 (following Sashiko review, with OpenCode assistance):
 - Restore the paused global set before enabling other sets so LE Set
   Random Address is not deferred. Keep the shared handle 0 check.
 - Invalidate the cached RPA when restarting advertising immediately,
   as well as when resuming paused advertising.
 - Keep the original timer and queued expiry until Set Discoverable
   succeeds. Restore the previous flags and timeout on failure.

Changes since v2:
 - Drop the two applied patches. Track ownership of handle 0, refresh
   the address on resume and defer bondable updates during suspend.
 - Build advertising flags from applied settings and distinguish a
   busy controller from a command rejected before changing settings.

Changes since v1:
 - Initialize the timer at controller allocation, serialize changes with
   suspend and defer address changes while advertising is paused.

v3: https://lore.kernel.org/linux-bluetooth/20261217024147.512909-1-luiz.dentz@gmail.com/

Luiz Augusto von Dentz (1):
  Bluetooth: MGMT: Expire timed discoverability on suspend

 include/net/bluetooth/hci.h      |   1 +
 include/net/bluetooth/hci_core.h |   4 +
 net/bluetooth/hci_core.c         |   1 +
 net/bluetooth/hci_sync.c         |  75 +++++++++-----
 net/bluetooth/mgmt.c             | 163 +++++++++++++++++++++----------
 5 files changed, 169 insertions(+), 75 deletions(-)


base-commit: e3671e6b14eca4a112a8f4ea8bc6e43b31f5131a
-- 
2.56.1

