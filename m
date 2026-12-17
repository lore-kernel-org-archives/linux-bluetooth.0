Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531641;
	b=EDQIF35gtAPtP3G+PgLsMlPutPqzOtowocSrrwx7Nuv/a0nJOrOppSBJLGDoQT+IOsJ1
	 7euaB6hGx2LKFpQfZxQfIjqkjy2RRiImD3igUruwJ7RD8gQThsrsxgX7UyFiLOmaRjJiI
	 td4MzCikTSHaa6MuUK2P0rQoxCGlBXeGhfqMBA0e1TDvvD055IMcxoD2Co4UXrxPuoN6v
	 8osNHa0EwNzmLMk8KPXVY5Kvr16nBDMKhOVvwlkOosXXpFoGJ16DLWYJZQwVOJVKDIPcR
	 MuvlE8CIFqOtChgFs0z/388RhNEj6mL82sDxWWgMcTyXeScmKkXrXL3w4ZPjh8SeZRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=D7u6rGiVXTyrtpNq8T4SfT3WIX7vujm2T4h0TbaBV3o=;
	b=BctZ7xCkUXarzGCHlLTZfWV+0dd2w6/AjTK6KjUfCQOPkcKMVDPIxK+qF05Ev6GUbjdw
	 vDYoUj2zeFNpp9N3Mzuax2aN32/BNzR2I4wReuV2pbHTUZRm9x3IEC1mUoYbErR/oORE5
	 MDL/1sggDTQe2XIuc14h/NlS0WKkjB0NLh/WfWra7+IROlkyEdHZxwQPT5Yxxp7yVv6J3
	 m7PtE1sCkrSaKxqc+yv89sXGrt4V9OdWd2RE6bWcrVn7QVKMvs80ZHpCYrey5zuasgQD+
	 T1rUjqTWZ7g9GHBKBGKoRzZOQaCqKxzCptsR/zWmHEp/Fege9VQV/r2NZ7cy8QgF35A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eNBJiLTi;
	arc=none smtp.remote-ip=209.85.222.53
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com [209.85.222.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31B32606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 18:20:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31B32606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eNBJiLTi
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-98fea7e52b7so520311241.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 10:20:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531640; x=1798136440; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D7u6rGiVXTyrtpNq8T4SfT3WIX7vujm2T4h0TbaBV3o=;
        b=eNBJiLTiqngwMFtgoMx4J1nkBrsYS2dNZhyfsaHvIiiu8xm+iz7iAM3IylwHoAU9SZ
         CO1JjbbaEcz40oW80JGqBQDAwmOo6GWS1uTPqg0jtSjYYYn6QPzYkiqnNFNHxftvXhdt
         ceDDrWAmGp0GcVBYngyw0+pZgeJ1kzW5mvf4lXao/roLTuf35tMFQNXbr/IeZcbjMSPd
         PVlKObkYfkVDHIWSwOnlOZq3OdSpKtchqk/a+7vYsGQiRw0o+fK9QR9LScfruPRH7yjE
         JpH4GDFy5jaKAqchlyWQg/6UD0zbI3lu6uYIQNbcofvY0ney3vAStWYtM+fLLWnJrSiU
         Wlxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531640; x=1798136440;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=D7u6rGiVXTyrtpNq8T4SfT3WIX7vujm2T4h0TbaBV3o=;
        b=SywhLg2sGGSbgiaatVYWZBHNpnxJVdabrqA3/Iz/U3YFdevB1pzB94JDiIYZbMzpXL
         cdAe0mkBZB3dBnjiA8L4lBVHfYqWhQBoOTbjZjH7E3gc40k0Zy1I0BZRmbxrm6fvp07S
         01+JyZi/p8XqrCWUPsbyYG8CJDS7UKAsGniVPqLMx+fd76wWBB+cnUywT0zbjiabi4Mv
         DTNkoM5B06msc9iq9lYnsDpHdAgf96ZNFAbptPu+d/QgAPdAhUe07zfW+dYYvRnVK+8f
         zsOpQAxvph1de7/5vm8c8mQe+WxRbbvh67gomUWTKwTYue6X7bHyqRZmw5y2kSP7umb6
         Ettw==
X-Gm-Message-State: AB4q+uFgewQfOPzctZBzilP5k2uOyZXO0Hqg2eWwRFeUT7USmClHryN9
	KuccyEWlQ4tR8xfsku3zDczXr404n3dxp4XnvjRMDEpK7q0bFOO+bIqcvCYMYkr9JXw=
X-Gm-Gg: AZFdTZf6Gh8V9wezZhmPzuV5OgvadMLsU57iDIfZqBlFEEyl0uyxddMfkSQFTw8hhxp
	7ev+hSLdLVvjbbOvSVUqxx91gCa/N81lbp2B2bChkEBveszLMwFyGyxIWDkwqD325dcJdjs6M0E
	wHQ+6Ztje929gyuElZvvFtkagR49Rf15Xmk2SU+rjOHaln/HhqbLv6ae4PWuScj19x/fmI1KRTk
	B/9x1UG7hk5RW6s4s3QdIwuj+DpdulGHivGq8dR5JMNH4k46tXpAHQ9KY1ZUqmgZVE39SA0vOJh
	VMItvTOrNcUC0HWr6DxmSmYuF8b5+4AwsRmvI4C3npW9EFyps1bF40RxZlaaYKMTyzQJfVYRi2O
	RVra5ypAAw7afX4dxOGIoZ+dQqlBa02OvCn5lfR+5eEYvEbAWJVfc4nB90ZzBtPUhQleY30uzyh
	InuDoeVqhqdh8g/iR4o9NoINsAz6LnY2/oM69BQRq1BpZXuOz9LADjKsjyyV996m6tLqeTHS2aa
	Y4FJczwatH4Eqr5WftdB+130vNpzQVUdFCdQx3BzAmWt3X4tKk5SE4/atkOUr3wnO9S1aujkCw0
	bmZg2mk4J/nKuDkjqy5CR5QlGpS0HkVdqQb9ZnlVw9zyhvSIUaekjeG2NzFyEz/YXSy/nqz6vp4
	v7aKykeUy6F6RJP/Rg5y6qUvq9M4L5fmm17OcHx1Y6WFdJnQ+2nN3hz1prSf0NbMCUaDWpcEWvR
	1O
X-Received: by 2002:a05:6122:d8b:b0:5f0:5058:ec8a with SMTP id 71dfb90a1353d-5f1bfb6ac01mr1734741e0c.15.1797531639812;
        Thu, 17 Dec 2026 10:20:39 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a16918b6sm2878295e0c.0.2026.12.17.10.20.38
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:20:39 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 00/10] test: functional: Cover stereo LC3, broadcast receiver sets, AVRCP and discovery
Date: Thu, 17 Dec 2026 13:20:23 -0500
Message-ID: <20261217182033.965384-1-luiz.dentz@gmail.com>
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

This series adds eight functional cases on top of the discovery, HoG
and LE Audio coverage series.

Exercise stereo LC3 on one CIS at 48_3_2, alone and during keyboard
or mouse input. Allow endpoint.register to prompt for capabilities so
both endpoints can advertise two channels in the setup scripts.

Exercise AVRCP play, pause and play while the A2DP source holds the
transport. Stop a bounded BR/EDR scan when the peer appears.

Check two headbands, a headband and an earbud pair, and two earbud
pairs receiving the same 48_4_2 broadcast. Check the selected BIS on
each receiver after a source restart and verify that powering down
one set leaves the other active.

Luiz Augusto von Dentz (10):
  doc/bluetoothctl-endpoint: Document custom capabilities
  doc/functional-bap: Document stereo and broadcast receiver tests
  doc/functional-a2dp: Document AVRCP during SBC streaming
  doc/functional-gap: Document stopping a bounded scan
  client/player: Allow prompting for custom capabilities
  test: functional: add single-CIS stereo with and without HoG
  test: functional: add AVRCP playback control during SBC streaming
  test: functional: add early stop of bounded BR/EDR discovery
  test: functional: add concurrent broadcast receiver sets
  doc/test-functional: List the new functional test cases

 client/player.c                     |   5 +-
 client/scripts/bap-stereo-sink.bt   |  14 +++
 client/scripts/bap-stereo-source.bt |  15 +++
 doc/bluetoothctl-endpoint.rst       |   9 +-
 doc/functional-a2dp.rst             |  15 +++
 doc/functional-bap.rst              |  63 ++++++++++-
 doc/functional-gap.rst              |  14 +++
 doc/test-functional.rst             |   6 ++
 test/functional/test_a2dp.py        |  24 +++++
 test/functional/test_bap.py         | 158 +++++++++++++++++++++++++---
 test/functional/test_gap.py         |  19 ++++
 11 files changed, 321 insertions(+), 21 deletions(-)
 create mode 100644 client/scripts/bap-stereo-sink.bt
 create mode 100644 client/scripts/bap-stereo-source.bt

-- 
2.56.1

