Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924088;
	b=NvdEyxUHWOik4JP0k0fuxAEacCLS2zoi1uq0+U5yxqaQJcCop8kfG4cpWRnUd51R/E0b
	 +MH818ng3FoXSN7TW6SYs/HRaTIX6IVQNTOW1uS0ti487fnc4ddfCOn4cIANAdve/fZh9
	 iq3rEhCkgwPcLnfPl3RC/eRjd+4lrpVJpmrTwgNbRrThAxPygUkhk71ZOalE8QG6Sz+ph
	 vGnj2wgFmkhzNd9LR1puOZer1SAVZEV113UX6OW11WMtelHXa1RpeLWA9Z73OsAD5L56y
	 y6Tp8qeFmXA/idlmq55emSF30yUvZgjZCkncjkujxwDpmL92ZnVleqMbRCWINwWp9bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zR9kosfcW92YQ85MixDxKfz6CDJvGxNMo/NOovJvuOc=;
	b=iJAYEMYCqSW9AG1AvAJ7kJZKbXn2GtTfzGLgCkhZFvINpWSF1kerjTaYo2uochlO2hrg
	 7pAEe/48y5C3b5EcWNsUBw2IoLlnEv1xlTid7pAO/pra+f6AknhMLKTYwzXpC8Ei87Ob2
	 HaE/g/SlmSPVXpe9Iovm01e33T5qspOLMyZICdgztc3ir+iiHSweN+Chi9ki0YUkGVTZ9
	 kccNaz7XPvFTnB+y9U0vnSU8ZxQlMBOMF3xPBpdLjErUTNaR17ib7tJIZrLVWO2qVhERW
	 6lTPlVipwMg8tnDURuXPL6D/XXRyHE9XRaasW2Pvy2lZsyhDwwTFPqFleLrPeMbiR+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r8Ztrr1g;
	arc=none smtp.remote-ip=209.85.217.53
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com [209.85.217.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D8E3606A325
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 17:34:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D8E3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r8Ztrr1g
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-7d2b25786d9so72170137.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 09:34:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796924087; x=1797528887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zR9kosfcW92YQ85MixDxKfz6CDJvGxNMo/NOovJvuOc=;
        b=r8Ztrr1gAXJdjxB7p0dC0LWyiH45uUNOYqk8adDLZSSNhokbzZ79SJbCZcY1uNxZrr
         8D+0fvaa58l68awQiarjTt0GtJpQYlj7UJYz/Ub/korZYaC+0Y8z1dRd/CoV2f618cOy
         VfPog5PtQUnGqcqgb4EesDgHPmt6qIMBx3K3Bof+Kq+G0rdHX5HzV1eWIzvM7oD4yaHE
         b/4C2z/dpdnDsL5DIS9l4CllqNa7Sr9muQxR4/tjejlSp50T2cuxTM5meAr+5KZKiAso
         O5POXBTqPfxYqum7gxArh62BDxjvdVSvZ8e6i70QSI3v3Mzgwfw6c4ldRvmFdOpAMY50
         8vrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796924087; x=1797528887;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zR9kosfcW92YQ85MixDxKfz6CDJvGxNMo/NOovJvuOc=;
        b=umtL3LoiELLbYssLfcG327bQr8oxx6UqpELRQEvFV66GfrKqJXKHIsnsJWHzamL7aJ
         P08EtHyPdvT1A9abbwc/B6A0CkymJ9gtCEV9mn1hQGXPPX4Fslo1DyJkg3mJHn+ZgmMr
         Q8eDydE0JGYIJd0WBAzhB2L6clgJc2wbzugvd1Yt625uzIRX5iaCw3KtWqFp6pWY1+jg
         DqzTSZbYyPrid86nwfKi7oCEt5uJTBaVIUukoBbm3yhsVvQT0k1bqAiP1NmB5EG4G7Vk
         C5k7a87FatpRM3jOFwFZ55NAIdCsp2daP3cM20RyGXbo2vAFeDjBEJPrI64vvvAwvhzn
         Xi4w==
X-Gm-Message-State: AB4q+uHutVnu8Ow+0bVGdzVFZE8TZ2r3fyd7dqXYioJ4M7Y5vaTXjVyx
	lbfb7GZfletJLoKGpcYZHN1616vmOQr2C4JjQnr3x4q31B/rCODDxnOH4Ecrnvpb
X-Gm-Gg: AZFdTZc+pzuhB8tQjEGVHlneDB9ij54jJXqe2+cLhEDplA65rasKd1vOL7SakeJQF1x
	IdQgr1oF0W8S2g//GyelUOOwU7zE8v1RbAMOGu+SFXncNjriOsz6YtfUD7bLDnNvgDQ1fsUHWHQ
	iAa6QNYrGZp3vJfDTtquP07Moymq0QpKezi/eCHtxNw4VmbDS7ur9xIPGX1m/pAFfnheRiAldfM
	Trh6e8VSFv95e+hZs5iMVL2wvtuRN+tggawTMVG48Em1ThQN3hxkGY1AjL4tYFBgYbTDkvtT5ab
	/zie+Y4e3+fP9kbUuRdSGhUGWGLbR2+IOWi0cYU5fZTE/1Qz5K0N50aT9sWnQMDiH35/izFljT4
	YaNUHXR4OLIN/CH/S+B5OSGvP8f9XXXytdjapXbmNm0sptuOjxNR6z425TH5TZRvq74QnurzIEb
	s2NNpK9PQ1ZIBss2Cwzkx5Jn/69Kq10n9GIgk02FVMn0XFKQaIONmgTi0MwiIXvVZBRv6RXZm0w
	7aZ9OQ/MY0W3JADLVzJ696ArSiAt933xn3R7G0PThawy8gX2bfg6XOmKBCi4I0WVLC5ZSMDLlUD
	q6/dYH9d5ac9wqZpZgPbiaumeFpA70ZgUnYZH49iKUgSwQOuUPPYdUyQ7Jr3qy37wrDXKXZ0qGw
	0P1JBNS+jxSGRCwvYxLw3peByaYdueQ+WKYRjWCRkHF4Z2igafVk0PXg=
X-Received: by 2002:a05:6102:334b:b0:7db:2e75:9d98 with SMTP id ada2fe7eead31-7db490558d5mr4376661137.29.1796924086967;
        Thu, 10 Dec 2026 09:34:46 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db4856abd7sm2381529137.10.2026.12.10.09.34.46
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:34:46 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v4 0/3] Bluetooth: Fix discoverable timeout and broadcast sink QoS
Date: Thu, 10 Dec 2026 12:34:34 -0500
Message-ID: <20261210173437.3632179-1-luiz.dentz@gmail.com>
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

This fixes the discoverable timeout leaving Inquiry Scan enabled, and a
broadcast sink reporting the QoS its socket was set up with rather than
the one of the broadcast, e.g. a 40 octets SDU and a receive MTU of 0
for a 48_4_2 broadcast sending 120 octets SDUs.

They were found, and are covered, by the BlueZ functional tests
test_gap_discoverable_timeout and
test_bap_broadcast_ac13_transport_acquire.

The series is based on bluetooth-next, which has struct
bt_iso_qos_ext.

Changes since v3:
 - Patch 3: use the Max_PDU as maximum SDU whenever no BIGInfo was
   applied before the BIG sync was requested, tracked with a new
   HCI_CONN_BIG_INFO flag, rather than only when the SDU is 0, which
   it never is as sockets default to 40.

Changes since v2:
 - Patch 2: point Fixes to 0a766a0affb5, which made the QoS of the
   listener be copied over BIS connections.
 - Patch 3: fall back to the Max_PDU as maximum SDU if there was no
   BIGInfo, and stop updating the QoS of the PA sync once the BIG sync
   is requested, as it is then in use by it.

Changes since v1:
 - Drop unrelated devicetree changes included by mistake in patch 1.
 - Add patches 2 and 3, fixing the QoS reported by a broadcast sink.

Luiz Augusto von Dentz (3):
  Bluetooth: MGMT: Fix discoverable timeout not disabling Inquiry Scan
  Bluetooth: ISO: Fix BIS receive QoS overwritten by the listener's
  Bluetooth: ISO: Report the QoS of a broadcast from its BIGInfo

 include/net/bluetooth/hci_core.h |  1 +
 net/bluetooth/hci_event.c        | 22 ++++++++++++-------
 net/bluetooth/iso.c              | 36 +++++++++++++++++++++++++++++++-
 net/bluetooth/mgmt.c             |  7 +++++--
 4 files changed, 56 insertions(+), 10 deletions(-)

-- 
2.56.1

