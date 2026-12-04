Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350074;
	b=kADt7qVqhmnNHyjwhHkZHlzZwMSBQ8esnPEHdy2zYwrDHO/WA3g2JM/2bOoJuqVVa2xe
	 /VtqwgWcgcNQnwUSZ32NJxsXOYlj1yJQSPIPHIAr91QQeLAA0u2JbVlHSj1t0UsqKCbJ6
	 da+hxnhquBVF9IX913CaSaY3h8RNIpMas2YnLqz1r+WvsfnnGSwrFxg9azDzeezUjBkYN
	 BgoUMw6+cGqZv4aKzBYA/sr/jKUaUgeqI41tpYBGeopz26zlT88HNexNM1UXMZt2gDfK3
	 dtwGUdAdbdpduwYmyRDUcjAIaxuYAPC+eS8iVXVmL9HVD7d3YmeGEBDo6A5LO5Vjw0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=5zLkrVWmxCnG9KhHqHhbPTLKLUtk31CT2QcZUTc5tvE=;
	b=YO1PiPyUf9t5BD32ADZeLo6SXFx/Q9iFd4+nxmqJNhoyZ6+twAkrp5CqBDvkgyGhKK8P
	 ZYwN5LS4Qb7PtX7Mj+9IA6entkYh+OIaVbFbyumx4yyh1YBsa6cRvkBY+At7NfHHpEY8E
	 s4W/xOp8Xd73Om4BD5q94DZkidGADZWAw4jWyuUjETE77xAVRl4RsnGXQLvMQtmTX7uEw
	 1c7kQPrHH3LYdaDp79Jvq8nrfxMnrq1FV/E7svfnJWthyxlb4z1jAOxUlNeGjP5kJn9XR
	 aQTL+Va0ITgMM7CMRWKbO0L2pLIk27DiA5EBYq4oxLz6cqi2KRi52vap0vih6/y4G3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ahrEl01h;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBEDD606A322
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 02:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBEDD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ahrEl01h
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38747f42472so711148eec.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 18:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796350073; x=1796954873; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5zLkrVWmxCnG9KhHqHhbPTLKLUtk31CT2QcZUTc5tvE=;
        b=ahrEl01hsB3H7AzA++0sJbFW45/7Nbn7+zvKlx38TO7fqLelvyr+BLStXGco/MVR/Y
         997FsmHPrZ/k8nEp6QAirXet9bTvl2v0qEbDaU7JUPWDuGilZ83FpFqFciy+DwWmJ2nt
         iz8eJ9GPSRmePMEMkGnxdcQFWFXDGi+pfddYBnPa/csW30d7tSe5VZksOnG6eG/z3/ej
         B8lifunrgLKxpWKaWOYhfaGgT7X4BNSgf5iV0BXY5jRilLbbUwiL4TKXXxyWWKcLEQ2J
         nc3+X9ndMyFoCks3HTnAGbGtLFCgw357fjBhfJ/nSxusKL10oq+VnbNnFPG88paH+MhX
         wFJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796350073; x=1796954873;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5zLkrVWmxCnG9KhHqHhbPTLKLUtk31CT2QcZUTc5tvE=;
        b=Eph44Eo26cECNXjTQr7BGitK4AsCu5MwCZem5VHfH9PVp1JPZ8RqJKanPL3OILnWUV
         Gl0xrx3JMQs4wMldsBYZl2p+tTu43NgIDh0OA+G2iQKl2PxOGqqJZbZe0W8HFasknSSV
         NUD9C77G0l2qNVUcmu7nK7ZevkvbYNDptWD3ORgg0U9pq/ZXy2hnRSXKINptOfcvpH3K
         KraGNqsWZczFUvC/cZN8WVXng7SA+M4Z0XPO77t3ZkyYx5wg0bYc+Dk0YcnnRVnSfT4B
         +MGmqjoWTaF8OHO0ywLD/K3lisOoQxWOP6OyDy3MCD8+P0iJqiWc1pz4mZSHaHlvDykZ
         2tIg==
X-Gm-Message-State: APuU4Z9J4z9eqFVFy0ItSJ+Cblw9awd8ktC+AE+HD/TqPePyxuH3jZLr
	j5OLwshNWmu4AAfYQQRr9s9CGi+qjH2vF/i6KUKvQi2TQv01sO4tz69eaOzFlA==
X-Gm-Gg: AZFdTZd9lWe1b/gQrWs1KuCP8zoTJNO+cIVExgQzNJb67opvYB36VxpWRpgoNeGA4JI
	c/XLEuy/rx3ZwEOD6RTxY6B30c+LArPre3yZOIqB3lwpRA+wfInd2GB0KlUumAXhSupYCq3jXPr
	t6HPODgkxck2UggyuV34pHjZ2chXl2AyeeX4gzzwatVaidhWHgPs4kyiXnaiQTBuEEEnL5z4bqU
	2jRtBaxEbu1Qci6D6M1ggQ9awKzrLjLkBdLl3+quF3zSyea9Q1dnR8D9GDkjIs6vw9PPomDYo6G
	hWny6gDPIFaoHGelQb167p7i3gp4t63SaHY1+TttGItl9/KZ4arow7vFUGFGlV66eFxbRJ23Bt8
	gdAyloOnS7mYKQMfJBqSWhzdVS5pnZ8nOSPvQth0bbs5A+FdOq69uQ8oG3uIscAdWlC7BwWxQMc
	ez5Jno+ZOFUsHfQpq5rKPQv2ZJkx1ILOSs3sYUX1XJ9hd0h6LzspIXB+tG5eB7b3Rr0vsve6aex
	9H1767rTla95TkFHMnG1c0fty7dQ1WkL7e4BKmh8z7LR9YAhXjs9UmVPVHM
X-Received: by 2002:a05:7301:c009:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38751fc4070mr591545eec.1.1796350072806;
        Thu, 03 Dec 2026 18:07:52 -0800 (PST)
Received: from [172.17.0.2] ([4.249.21.147])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm2492264eec.11.2026.12.03.18.07.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:07:52 -0800 (PST)
Message-ID: <6b122078.3c4bd951.62a9f.58e6@mx.google.com>
Date: Thu, 03 Dec 2026 18:07:52 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6977692679602791264=="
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
To: linux-bluetooth@vger.kernel.org, shuai.zhang@oss.qualcomm.com
Subject: RE: [v3] Bluetooth: hci_qca: Wait for baudrate change event on WCN6750/6855/7850
In-Reply-To: <20261203024327.2187822-1-shuai.zhang@oss.qualcomm.com>
References: <20261203024327.2187822-1-shuai.zhang@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6977692679602791264==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1230085/

---Test result---

Test Summary:
CheckPatch                    PASS      0.53 seconds
VerifyFixes                   PASS      0.08 seconds
VerifySignedoff               PASS      0.08 seconds
GitLint                       PASS      0.22 seconds
SubjectPrefix                 PASS      0.07 seconds
BuildKernel                   PASS      23.04 seconds
CheckAllWarning               PASS      26.19 seconds
CheckSparse                   PASS      28.17 seconds
BuildKernel32                 PASS      23.01 seconds
CheckKernelLLVM               PASS      25.26 seconds
TestRunnerSetup               PASS      553.02 seconds
IncrementalBuild              PASS      21.78 seconds



https://github.com/bluez/bluetooth-next/pull/1277

---
Regards,
Linux Bluetooth


--===============6977692679602791264==--
