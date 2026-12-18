Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614718;
	b=f0WteH57rT4MtFu6D8AS7mDWhKMm06Iig42mBjqgpyLZUL37pmAcDAQUzB2g5TVkRQ29
	 LNhsSFBGb5itc9cwv/txsQ4pnnv7ENnTmpNwGsEYj9qb9f6F1Lx0T0v95bBe77d8pNFcX
	 FMCefo1AYW0WpMvZTDxYS8dzbUwUwF0+HWsLOKbX6zCqY3mow8CRGOQgk7gY47cvlzGxx
	 0udcnvYYAbW1lb+y2cn7aKKiBkE1NRuZ32gz+xmur9gGxB0UuYDZJLRH5B4MxmA9yaQx1
	 GWoTTXFRoxRLZ6b5UmT3QYQFyfad2k6WOsSNJtJVd/p8M4j4yl3lzR9DS+g782c3I9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ckjaoHR7rxFekQOF1kSeIw2oU6K44vFVKgSPb4EbB/A=;
	b=3lw3saF+wUN5RkLeYNfbed39v8X1pT29p1ZT8Q/AyYxpTUGPQY0hjFArZ2bYfQld2icL
	 oGk6KejU2BXCLCaM0rBwuTIo01kwb9xIoQeVJuPLJ1GzT9X4I3fUiwXq8lO0OwKwYBl+2
	 IFlUAU4eaSfeOv2LiaREL5+DPWNA4aV6VZZPuRT5SGUiyVlTiLxYXDAg35eLsINMNj+xf
	 FqzVYuyB0hg87bJk+MFjyh2X8IDZAXr/gJjXy5d6o6hezPA7ZiuVxDeEs37Zp57uIIJIf
	 R53wp4e8o9ILavUcVcETz013HBrChn8XAXMJOtVQC9ulfp49yJRGoymy9h7gy4FCK0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AwUPIxDr;
	arc=none smtp.remote-ip=209.85.217.42
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com [209.85.217.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2780606A333
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 17:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2780606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AwUPIxDr
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7dbbdb25f95so1212119137.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 09:25:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797614717; x=1798219517; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ckjaoHR7rxFekQOF1kSeIw2oU6K44vFVKgSPb4EbB/A=;
        b=AwUPIxDrPlGLhRCVr7e/4vMr8YEeYjnNMzKt0gRiUx055sXgM95Eijp0T5Oq5zZRB6
         rUGD5aTPasV51pnR3Q/y6CAKMjI9jLu0X31CYJZD+Rsq9P84U1aLADyhzeqJ/ltYpjzn
         W5FJ6dV9CPA2uFzDT3/eCxVrxjzzbpHq+6jxRCCMGfay/M06LLY9dSU72wVsgCRtfFmN
         Yp6NfRXYl3IKeEyeyQtF8u5JdxwpLhRiI3LDqPmB79WbEovtlYsDEzcmBYZe8z5jh7Tv
         Vy5/OT7DPSCcfdUQkr1TYv322Pl0vGi/Li6MqyIERsSs0/ZLwTcCK8oZRWn+onQknAHn
         CNvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797614717; x=1798219517;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ckjaoHR7rxFekQOF1kSeIw2oU6K44vFVKgSPb4EbB/A=;
        b=G4AOm22oUyiOeUG06ixq6R/4HhInVVTIlOgZoeiz4bn6Qy+xh4P6mklCLhurKWmx5r
         53tbJbu+FWt8xLSoAf7yAdxdW/wroe3GBBecZVPZCxXBfyCvBiIHhm7BmxMPCddDkQcr
         X4C3ajPj1uaCXG7BYyi8xT/HWK2QE/KiN5wCOKkvukxSc8zQn3gZicZ8msLocPuM3jLd
         h3kpf5Kl4KIUuT7xlpzN9QrVmHqmFo2B1XQKDz3Pd2BoH3G0dYL8q2JHHbYk1jr9Ebmj
         GZw6uZ9sZ8hlwmVVE10DCPVoxT3ePqt9KEX+hp8RDPQxOIKmNkKERL9U9RpMYGOzEeog
         hifQ==
X-Gm-Message-State: AB4q+uG+jCD5+2BKkivVeDjWkblweURowZCVv/cMNM1ita0Vuh8Hd4Dy
	SlbhVCBMTTj+uXQBGywHRpTxDuDheusQKEUBymiX0078zYFHLt6Lw+pNaQB6zMYE/a0=
X-Gm-Gg: AZFdTZc4vS9C9nHSzkLo/DM1RyLBKhFHLUKlpM1K2T3a5aitvB9oL6lPwBZlX7G0HKN
	+UQ5noEB/vjebj087jHGIXvNgbl16K1Xw8qRZr8GqL3GhXwSznGO+iQCf5HuYO8nkwHK+BRoikX
	yjHhZMBxGbdV3ZwYcS4YyaBoktAtjdkvMDXApNT/2fPYcLxLcdxeJnWEDiI9VMi1LvkRXQxPJyL
	bKtXViNiqAbQA/yM600tIhClffb/AArjU+193uDqRh9M6B26MQpoZoN5+sqkeD1H4SJBAM8cw8P
	kFlNkOn4nt+CvnNVq1olAZ7L2n7oLX1GEe+LQGC2Ugq/ZcRvOEhjkViiGkAKrRPs30S76vY6rzz
	60ZPWq6tO8yWoJpXLEI/LcVrWlGlhGpdf3o4ApcWI82KQTXcIb3mwb7tto+C+A6r8PYcbkBKbT5
	EPnpp3DJImnJjlkeVRt6uCgrbAekUNhjY2488V+j9cQCKXtwMBDtTCQFJ6xcABMPIerPP8t9qP/
	3iKaIuaUTHJ3dYCRQA41VWkvVwiDuwOVvoVVoucim5pUzTz4qrTSCmsoZarm2pR6y53fH/2rTw/
	eFx0l8B8PYsxQzYvA6rY8xlc+EiHXg5Dyn+Iekchnv1HRVwiUCOLDGwBHOVHFUbuOhIGiexvqOr
	n3XtRWlB7jFWdGwCzE1+OHW/lar8zToVEGSjxaWwG1yRz3kZ0m6k2cQYEUR/2BH51y00a+zARHR
	qI
X-Received: by 2002:a05:6102:1481:b0:7a1:f951:664f with SMTP id ada2fe7eead31-7dd6c356fc8mr3061277137.22.1797614716673;
        Fri, 18 Dec 2026 09:25:16 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc07ccfd2sm3858860137.7.2026.12.18.09.25.15
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:25:15 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 5/5] doc/test-functional: List the audio sharing tests
Date: Fri, 18 Dec 2026 12:25:02 -0500
Message-ID: <20261218172502.2092634-6-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218172502.2092634-1-luiz.dentz@gmail.com>
References: <20261218172502.2092634-1-luiz.dentz@gmail.com>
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

Index the two receiver combinations for switching to broadcast.

Assisted-by: OpenCode:gpt-6.3-astra
---
 doc/test-functional.rst | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/test-functional.rst b/doc/test-functional.rst
index ffb291c2d14f..4baec94c62ab 100644
--- a/doc/test-functional.rst
+++ b/doc/test-functional.rst
@@ -674,6 +674,8 @@ test_bap_broadcast_restart_two_sinks         Two sinks of the same BIS synchroni
 test_bap_broadcast_two_headbands             Two dual-BIS sinks
 test_bap_broadcast_headband_earbuds          Headband and earbud pair
 test_bap_broadcast_two_earbud_pairs          Two earbud pairs sharing a BIG
+test_bap_share_headband_earbuds              Switch earbuds and headband to BIS
+test_bap_share_two_earbud_pairs              Switch two earbud pairs to BIS
 test_bap_broadcast_earbuds_transport_created Two earbuds synchronize to one broadcast
 test_bap_broadcast_earbuds_transport_acquire The broadcast transports of two earbuds can be acquired
 test_bass_past_transport_acquire             Broadcast Assistant transfers the broadcast with PAST
-- 
2.56.1

