Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296833;
	b=0n7FthyVUpyo1A8VVj4qg5CnRdK00EvLQTP0SJ6b4nBTArGOuyFUSosJhjy5bQ7bFNrx
	 2RkFt1f7CJv3MM3oKI0EGcsbh7P8uf1RcALkKg/SS5LTSBuOZsOv3EsjWqrS9g/wJLhVA
	 w8I/A3jjlOIMp1AKg/GYNUoz+WVbB3jxq/ZrlNg4h/OoIO1mNQ+2ELVLLcw98uD4H3jg7
	 NRrxraFILSEfajNqD6QpdZ3Xuo/5zwUBdh4UElGbCf6n8ykiILi8Q0f1kPXWN8N229Kst
	 6RWC3hKyuNsvhuUO45oqSGTWE7YkBaBuBvTNTI5ZfeOsHJ3moLXroSGOAfFh3+U/45Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9MWsHKfpj/tVrCt7O70ENJ15n0MUI2rN4l11VhZ/j4c=;
	b=kkWMnvL8O6oqnRPwPFvwYdC02nR+rLhZd/AT4MnndKPCXX++hpFQcT4jjPB0U7LQCRiH
	 oBsvsOddouBwEDMZlJk8yF5tdgdbl0c6IA9due5P1q2DH3rVHiG96lBy8LXNgDrXHj7zB
	 G8xu8dV3zLRCIqPsllzzB5Q/cle4slIUSOA8Qu2eK20p1Vm6h79FU9WVBVK5f6Rgh6MX4
	 AjmGUvh3KKOJ2d7vWsIhzDH/GGLQveWWv7pXlI2AQ+bqBIUe5NdnFlhv9SnXupO+xXNgu
	 d9jmxEuP4v9aEGuR2NN0Gip52PZbFYLjZ3nyglg/vsQhKcTOtk/HjfSPgnGJc4INs/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TVq7A9o6;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08FE4606A322
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 11:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08FE4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TVq7A9o6
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a9be758734so9098654f8f.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 03:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296831; x=1796901631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9MWsHKfpj/tVrCt7O70ENJ15n0MUI2rN4l11VhZ/j4c=;
        b=TVq7A9o6+PiDWaYcdPUasoPbYbUUxVq5qG3djmZGySotgplcFTtU9MjSFf58J7dI3A
         9Z52Y6rZ64z5M+IOCbrQM+WJV6x7puyYydIhNnfHz+R7k+DQ8z3lrOFFPyizy51yxTts
         saLxCqfLj++EEsPJt6Jc/Er6qlIl+uiE1U0bpsEGRTiNWtuMZ+WmTWfAxAhninr+UbAN
         Nd/J/RCVI7CzNqye6WqPgbGACmDIgcvdJBY3f+0wabBXgRbKSOR3ezd1EkyHQwPj6YtX
         R1RlT6UuTrR5dz5lQ8UXcx7etDBREL/IW7rjMzf+x7mrnfCQn8afOMyzacUPzWhKYJvr
         AzsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296831; x=1796901631;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9MWsHKfpj/tVrCt7O70ENJ15n0MUI2rN4l11VhZ/j4c=;
        b=cKV9Hk9oSvc3wbZFzyJsLJ2Hj6MbqcCxJD1184P2/shHJbkGuMtwqKUEk95dMZ4cGl
         TiYvHnoy+42+yWXmLJw6VEI0FMeArFYRv5YG28Yj0QPGM+w60TxqRU4c+WQ5LuyksJGK
         oWE4DcigOd/IeSXvHsI6q0MiTeT//qIFIU1fV+9FTwEX2l53fpquuG6uP+zdCe7TcDC5
         Bj/TMi9qalHfuFxUrlqoZ6hyr22zFLxcFg13EVqJfulSl/1/Qxy58GR3Amg8LPmaVppJ
         SwrzfJWrLoQ8UpJSorhmwhuWyQ7d6NupqU/LGV+DqW/jly0mvwVASz5XapU+HG3zfEBf
         Nhsw==
X-Gm-Message-State: APuU4Z8F3dG0yTLkER20cFULsIyfwinbU1hsuR2fYTQjO7LrLnSAQIAd
	1UN5n0JrvCiF/FY+p1eoTOnd47sscTgoVGDEUvdZ3oGiSfyDtkjG0sak794KacLw
X-Gm-Gg: AZFdTZcUVyW2U5zDdnHbOqirnkBzPMovt5YVcESa4wKMG1X/GcYlodTgy48uD72wnda
	UbhBD3f5H5sCx9r7acjqigV6wbPs7UZn1KaZKbqTKmN2GVkNvxUvniYwmG6KFWsd0459JAozCh8
	flfT/L5AntgTRGVWOOV9oR/Xl1x+L7E/A8rxSflUcR/Z03NU3a6cRDb3q2G3l/KcLCTF3gDF4Bp
	JxTtbTk3YfPnoapbEcZHcW8JW3JNQCkxxfiujSD7XDqgnZbPpxiw3thNcIBpDFu2cYRuXl/F5n1
	kIqVxLS6KkrAlPnXVmxjEAOHzclxHwDF+HB5Ou/1MLNhr8WNt3Zm9Qldc84LfT0d0pjHVzdisbI
	0I3iTL2FxPKzuSuTIrzZiT7DMOPte1VQWjh+BEQyL5aQ+mCnF4BQ6IyZ1qkztlx9srCZCnlgA4t
	pPMNdBctIzy9Fcfs4rHRFg/QSe3FpfUS2umG0ZjZ3RiNumeaNmyWVwgmIh6YfbK/Nba5Q+R3Xzd
	z23EJTygD/WdOLAMRp8gKXc/4bLlRJtSLp78WPl7FzyEFq/w2XoeSzEJgyJPDvyU72aQKmS+uH0
	4OagUrfmP5HUreJLe3RLTiv/cWN4DCLN/RBv66vM7/joUT2cmNjRYZlN70L9PnjBO/DwNWJfcgf
	NEMG+UYFuoEiDdGTp962FGvRNaP2WYIu/7PcBHPI7IvmCJIud8BdBofg93KuA9x+THWFS37s7Ym
	kvhlrLvQAuW/y/2A5hgFaooiGdMTviF1a6h9fIFqLR1vodnVcN4y05yw==
X-Received: by 2002:a05:600c:6296:b0:4bb:c0b7:6caa with SMTP id 5b1f17b1804b1-4bbc0b76d2emr263008165e9.7.1796296831303;
        Thu, 03 Dec 2026 03:20:31 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-44ee-992b-710c-ec8e.ipv6.o2.cz. [2a00:1028:8388:a84e:44ee:992b:710c:ec8e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb90660cb4sm1180869745e9.2.2026.12.03.03.20.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 03:20:30 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Max Chou <max.chou@realtek.com>,
	Hilda Wu <hildawu@realtek.com>
Cc: linux-bluetooth@vger.kernel.org,
	linux-firmware@kernel.org
Subject: rtl_bt: newer RTL8851B BT USB firmware for linux-firmware?
Date: Thu,  3 Dec 2026 12:20:29 +0100
Message-ID: <20261203112029.67332-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Hi Max, hi Hilda,

I have a BrosTrend AX900 Mini USB adapter with an RTL8851BU
(0bda:b851). It is sold as a Bluetooth 5.4 adapter.

With rtl_bt/rtl8851bu_fw.bin from linux-firmware, last updated in
September 2023, the controller reports version 5.3:

  Bluetooth: hci0: RTL: fw version 0x048ad230
  Bluetooth: hci0: RTL: examining hci_ver=0c hci_rev=048a lmp_ver=0c lmp_subver=d230

The Windows driver on the adapter's driver disk is from February 2025
and has a different firmware for this chip. With that one the same
controller reports 5.4:

  Bluetooth: hci0: RTL: fw version 0x01e72405
  Bluetooth: hci0: RTL: examining hci_ver=0d hci_rev=01e7 lmp_ver=0d lmp_subver=2405

I only compared the reported versions on Linux 6.18 with btusb. I did
not test any Bluetooth 5.4 feature.

Could you update the RTL8851B BT USB firmware in linux-firmware?

Thanks,
Josef
