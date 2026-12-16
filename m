Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457469;
	b=QfVDzEyFAVAWmj7tcc6Mun3EHstUXGQeBb5n5C25rz+N5sPu5uXUN8OQI3v7kV1beBkF
	 2FiMQ4GAMB3yQ65ci/dSpa1rb7iSkWi3Osg2AQbtAv+nC1vqhMOBAyj7zHAIWI6GU9Zbi
	 xiQyHKlCFMI+PD21TG2X+VCtAv3Anr1eoX9WUWZrPsTb5jM+v4jggvEUtegYMykLa7dDC
	 C56cEZ2qjtMOQWaqihpfD6eWUSkmghAKJqgmxeZXhyDp+zZm03uxVusM+QMa1t6xX4lFc
	 8utDAegVvmJ/J0rHeEFnMipB9A41ekuDo/N1NjHnKNlN9tgdjo9pBlU6RRD2Qi6ZLLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BXlrIGX/iBVwPj1T2fk0QvtRzZ9R78DDf4P0V2+3g5I=;
	b=RAIH/i8Xa1rVVF4gLcKMlTeBtxC8Wf/5EqujdW3QfLy+RWsIdJHxmD3S8F5+/LI+Xuha
	 0cFt2FAQBM+pJShjz+o//8Dz4fQs9LJklP74uI23YlvV8+JaeR04oOeuDueCAUl+jBx7R
	 o6eoMFHE9NKmzPNN+4vQ/0ig55KNGcWZwU6Aj8jEu1801wTo7ABiaaNeF8TpieDo0ZgI4
	 bCWg4Cwj0uOg2X0oxN2IxSObl3LrfTkYLje/MguZ+H6+eiBRCnqMnYLSiuoXxKywAZVN7
	 YGNBCJk6rBZB62AcIL93cSNmj5G1DIGmwfC84q5OG07tpKdtesYeU17RX3iDfEOLQbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ghFDUSlO;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBCF1606A688
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 21:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBCF1606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ghFDUSlO
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33fb4680717so28690eec.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 13:44:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457467; x=1798062267; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BXlrIGX/iBVwPj1T2fk0QvtRzZ9R78DDf4P0V2+3g5I=;
        b=ghFDUSlOytJRNRVdkPNZHJMyagswedCQSGPte2C6Syu1o1PbFq66lvjbDNSsHQ2dzF
         ZMVn9CAdP9JMjkVzizZwGMjCceS3gGdTOar9TbeYCOhZlNkRYuwJ4utkzs6z4Kmkdzs0
         HnH3gdoCyjYKp/SnPPBs6eHGUrm4MgvJR3oyhTRLzxRsQBWIAqECCmX1N3ZtOAvm+OQZ
         qloxLDu28mfey4F+6jEsVmYABEKYph1wlSarcq8frEn18qymj7Ao/AvFrW20FBuqvq75
         RKCRvbFHtWkBR3TVWZY05aRs844JN+QAaHEkBycJJiD5O3soCeeBpDq2GvlFQdQUbJtk
         hbqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457467; x=1798062267;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BXlrIGX/iBVwPj1T2fk0QvtRzZ9R78DDf4P0V2+3g5I=;
        b=Bl+4gI/j54ZTkALpXWllQMs43c9huzvScSspwOV+SWw7Yrom8ISOVQI+nNYr9heMbl
         CowoscplasA7y12y7WS/vy604bVK9eECiIUSc+I02vqP+vk9vAzk8iQC0bv02fHy4ETe
         UM7vEotLS9mpLye5WAk1VmZYOFChQPZ/CH9ubfiU5ys0v3IifyJJaI6Bf6Otw0WCHqRB
         aVTjRgJwRYirFz9Qof5iZS9+X/eiT4aH9dkBPyeRdL33c4Smnol/CtztXiWBZl1F0IkR
         uumP/5glvFFhs7OHO4Qsft7oFjhH0S3x3LD5BlWeu9a7xT+h1nuYAFdlMtQAFywixUq1
         OpAw==
X-Gm-Message-State: AB4q+uFqnheITovhjHDxNvK4QdK+F2VlRtGxnQ/oyEuZ+GJRZTG7UWfC
	tTyRp5oS01aT3mK5htqrAlqsUSB+YUTI636IS64wh9t7IVwuVA5xYXYsnxGuKGKI
X-Gm-Gg: AZFdTZeFXNFHEcPM+HKumHnDgodjpxJ4CaAtzHtFQca6RNVAK3sH9ojsk2hGiRO1XaY
	53q9kuw5IrKanSwf9aHazz+khFPFKzPYHFn1XtmNBCmCL0/AwCPvAJZdlup+H8vCS5c0lRwQp5J
	iLLw90tIwadr6O3C7PYgCXPfncCds0iKZ9sxr8HBAYncPQGEYVMaOd1yLYnYelhJQlVRzDdq//P
	HvH/i2Gdr5QnDXm6UmGt/FqqDBdICIFI/47yS4QZh3HYqNXSHIP0u43ZZhuSpT/sQtNtxhfSkif
	loE88NmOE24FLjFWp3NNhuLgRQKPwlkeyk42iWRN/O9Ybuhq7v2xeHMF5+uFSpCArT2Gl+vjszz
	DBTJ7K6aXd4ZgjnuA/VdSDDkkOMW3Jmk9AKDXNiLCSZ0vqk9wzKjhlmiKB1TZ7Tg0qsRjSpKgLC
	xmpn8jzaI6WKigr3jxlBPD0P75GPqT0uIA7u8ES/A+wBb24aoc941Yfd6Fn+OM5wUTItOleKiUT
	CNQnZx4xDBRMtX25sX2CFV1NY9m2poM9Qnc/hvzlSiKSloixYtP2rQEufN0R0Kn6M4EDk9lCC5D
	S9xmE5ona36ksndlTXYkn+6nev3eqysqMGkH7cVERuJqgg==
X-Received: by 2002:a05:7300:148b:b0:386:ebc5:4747 with SMTP id 5a478bee46e88-38a5760571fmr4864506eec.11.1797457466687;
        Wed, 16 Dec 2026 13:44:26 -0800 (PST)
Received: from Notebook35 ([201.37.177.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm14542441eec.11.2026.12.16.13.44.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:44:25 -0800 (PST)
From: Diego Francio <dfrancio@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: marcel@holtmann.org,
	luiz.dentz@gmail.com,
	Diego Francio <dfrancio@gmail.com>
Subject: [PATCH v3 0/2] Bluetooth: Disable LL Privacy on Intel JfP (8087:0aaa)
Date: Wed, 16 Dec 2026 18:44:18 -0300
Message-ID: <20261216214420.339615-1-dfrancio@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Since LL Privacy became always-on in v6.14, the Intel 9460/9462/9560
(JfP, USB 8087:0aaa) firmware crashes with "Hardware error 0x0c" every
few minutes when BLE HID devices are paired, dropping every connection.

Patch 1 adds HCI_QUIRK_BROKEN_LL_PRIVACY, which makes ll_privacy_capable()
return false. Patch 2 sets it for 8087:0aaa. Other controllers are not
affected.

Changes since v2 (addressing the Sashiko review and the CI report):
- Patch 1: also gate the resolving list read/clear and RPA timeout
  commands sent during controller init on ll_privacy_capable(), so a
  controller with the quirk does not receive them.
- Patch 1: added the Fixes: tag that checkpatch asked for.
- Patch 2: unchanged. Sashiko suggested setting the quirk in
  btintel_setup_combined() for hw_variant 0x11 to avoid using BIT(31)
  of driver_info. I tried that, but this 8087:0aaa part (firmware
  ibt-0040-1020) takes the TLV setup path and does not report
  hw_variant 0x11, so the quirk was never set and the firmware crashed
  about a minute after boot. Matching on the USB ID is what actually
  catches it.

Changes since v1:
- Rebased on bluetooth-next.
- Reworded the hci.h comment as suggested by Vincent Larkin.
- Added Cc: stable to patch 1.

Tested on Ubuntu 7.0.0-48 with both patches applied: resolv_list_size
in debugfs reads 0, and the controller ran for 3 hours with the keyboard
and mouse connected and no Hardware Error.

Diego Francio (2):
  Bluetooth: Add HCI_QUIRK_BROKEN_LL_PRIVACY
  Bluetooth: btusb: Disable LL Privacy on Intel JfP (8087:0aaa)

 drivers/bluetooth/btusb_main.c   | 7 ++++++-
 include/net/bluetooth/hci.h      | 8 ++++++++
 include/net/bluetooth/hci_core.h | 3 ++-
 net/bluetooth/hci_sync.c         | 6 +++---
 4 files changed, 19 insertions(+), 5 deletions(-)

-- 
2.53.0

