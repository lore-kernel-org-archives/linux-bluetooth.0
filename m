Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898756;
	b=MOY5cMR0Ta5vmvhqtZ8+XBQi9R2DlQrIirDUsaYMZcuafuqxVR0r8XHD/ZItmYnBEvmk
	 AJpnXKRtnbOPGOtjh2yKw3L7so2a9LpfqPHvmivizpbqe3AZ1M3eRfmlI3UNdP3sSdPSP
	 8VIR/r6TdqvFzV4cKSeBjspRYYZzcIr4875jRS/O4VIajXtpuonX/K7/u+LBIZPX5hKZt
	 lYlgYQHhgqhigMY1zlqh/PJLvTuuzzBzsnh2pZqpDsi5NF9dT+VPozTbNmuTtpZ/U+7SM
	 ZmP2Sz/0z1GHafLkzDVvj1UKmUsjdkXWH7LiDUEabNWD3e+1QglOezeNzj7tStLRdVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3vAcMZ9Bi63PFKF0wrbCObLIQ1JvlGDwLVdTSUDgQIA=;
	b=ECS21WgPGpnhFudr2CUVSKfbZnInwYXiWv6PV9awzqzpolUuc1XCwsVjxMzU3IG0TGOw
	 6/QAyGB9toZB6yBMFTvUpZkY1bdSrA6Til6lS2m7wFjkcQKKtJlkOvSXPV+TtNJhTMkeM
	 TMePaj7YE264Z9Hiw8FlW44D1hs8Zzj2lMw3sPmWWEtmZvyr6HQ5P+aDt18tXdFyxqmkv
	 2PYZXl7lHlTN8qQWXvk7/ixb6JXYGX6TQwA1n8sX70yjMvaLlKm8EUf+RcU7EFBzJX8+9
	 jm23ciCQJKOOdi/qLzP6owluOdvWtZGSsV+W7Ph5Hg+vN70gd/6m1OZWwsjDxG8ZiBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=J1iKrpVX;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F28606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 10:32:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02F28606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=J1iKrpVX
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a32576da88so1176250f8f.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 02:32:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796898754; x=1797503554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3vAcMZ9Bi63PFKF0wrbCObLIQ1JvlGDwLVdTSUDgQIA=;
        b=J1iKrpVXVb2Zf5ZdUBYngP3xbzPi+qVw43RKTK7J6g1/5f2Q0mgPY1k+sN4fT9V1HW
         BrWE4lpsU3cIm4oE28eaER+Tqqv751lzVjX+JWagj3KuWc9rdxSypyVOVcPBeLmWqnro
         vgDUhiQd5GTs7zSDO0meGlTaARuNryo/OpYuE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898754; x=1797503554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3vAcMZ9Bi63PFKF0wrbCObLIQ1JvlGDwLVdTSUDgQIA=;
        b=Tq0bnot5tfyqOvJikdXKTPX51nZvGfD2Yrv2LyAqQrZqbARAt69f8Q/8vGmVMxqRvJ
         eUmEeiJ+hUVOzVrutqkMCqW6WICH6SbPzAKFQTZ1cGliqwpkW5ng0c6lHbH54aO+bpQc
         EhEu8mK1K9K8JpBcTnnhFDvsbK2pYKHhPoFa0fyr5vDIS+5yI9sqhHMKOyLB4/Nip6VN
         qEuhpqyPi+T1iaVwvTZ5T+RHklg8mzv7q7yt4W8IgpxoRcyxocbsDaO7EVMAYLU33vea
         C10zrgIWPjVcfIkfyOwdvkjeIMZz+Qeb5DIRTX671e6RcHXVplxPqcl3gTTXeWPJIPvh
         JuUA==
X-Gm-Message-State: AB4q+uELlY3gtWwkP3E0QmO14/MMzdKvIrk8rdNR7ESqcnUnB4mZM6O2
	fcPRXWcxRKoQ49zgmxELkh6m27CpBdGSU6EE53wrSAsOdbhnwRU/lX7HU4l+A3KsaGYe6O3SW/D
	tuQnWJ7Y=
X-Gm-Gg: AZFdTZd7g2JNeHr48/0XuidgKKuP4oW1eyM+W2ax9ZjkIRVHIGN3Y9d8wf5TKTwnatd
	DADBiWMAzDwoU0GpiqyheHpCbNJTYBEq7WhPzANpqHOpkWbLYUnxaIaZrTC276jDVpFr4sBZn6K
	Riypknx7A1ZyUbUfp41a+oy6uMuOjNwZzupxoMKfDD/Lc0H5rWaiGrs+wS3TGIIE2/FykYoPCky
	nlkqy4R/rja9K00L0qNelQCOZ33MZPy/UA4ZmdesE3BD5W6uIh+JXsBZy/i6GiMCSHTb7fbp6Jj
	SH8xYPFBVa8xHK9FopFPKs2FQRdVdBRNjCFIQHDG4p8rCNOoQlMtq4Tjcmpw+BRt6y/ViYnFHCR
	SkKFQLp+gnL2sIsN+vTdzYm5gYNBLuqMy/jh9fylMLHjDPB62qvG8w99Z3yLB5Mua9WWQUg35+V
	xPVUtGRnTtLE6Q6w4FDxHdpEdPPMHqu0HeTWFl5wNCpgOWSFrGvJMtNxqvHxpATI1TNkdRFrJ6F
	Q3AseoejxFanZN0ES9JRK9pv201bENyZkR1MWmzYsCwuNghoLr76aM88g9MN8Nj2ITseKNjBMD6
	gNcsCwLTdRerNYM9e3CTuY7YX+VtOybDkpqTISMVoe46A+J4uisjIB9ljLD7vBQonMMTVYc=
X-Received: by 2002:a05:6000:2512:b0:4a6:e1ed:771 with SMTP id ffacd0b85a97d-4e19fe70604mr4817925f8f.34.1796898754163;
        Thu, 10 Dec 2026 02:32:34 -0800 (PST)
Received: from SMI-ubuntu.sueba ([2a01:390:0:101:8996:de84:bbe9:eb7f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6c2bsm12773723f8f.5.2026.12.10.02.32.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:32:33 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v5 02/10] avrcp: Fix listing media players up to item 0xffffffff
Date: Thu, 10 Dec 2026 11:32:16 +0100
Message-ID: <20261210103224.491173-3-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210103224.491173-1-simon.mikuda@streamunlimited.com>
References: <20261210103224.491173-1-simon.mikuda@streamunlimited.com>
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

GetFolderItems for the media player list stops once it has
end_item - start_item + 1 items, which overflows to 0 for a request
from 0 to 0xffffffff, so the list stops before the first player and is
answered with Range Out of Bounds. That is the request the BlueZ
controller sends, so it never learns the target's players.

To reproduce, register a media player on the target and connect AVRCP
from a BlueZ controller, whose player never gets a Name:

  btmon: AVRCP: GetFolderItems: len 0x000a
  btmon: Scope: 0x00 (Media Player List)
  btmon: StartItem: 0x00000000 (0)
  btmon: EndItem: 0xffffffff (4294967295)
  avrcp_handle_get_folder_items() scope 0x00 start_item 0x00000000
      end_item 0xffffffff
  btmon: AVRCP: GetFolderItems: len 0x0001
  btmon: Status: 0x0b (Range Out of Bounds)

Fixes: d6bb0111b569 ("audio/avrcp: Add GetFolderItems support")
Assisted-by: Claude:claude-opus-5-5
---
 profiles/audio/avrcp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/profiles/audio/avrcp.c b/profiles/audio/avrcp.c
index 20cd6e203..378b5350d 100644
--- a/profiles/audio/avrcp.c
+++ b/profiles/audio/avrcp.c
@@ -2006,7 +2006,7 @@ static void avrcp_handle_media_player_list(struct avrcp *session,
 		struct player_item *item;
 		uint16_t namelen;
 
-		if (rsp->num_items == (end_item - start_item) + 1)
+		if (rsp->num_items > end_item - start_item)
 			break;
 
 		folder = (void *)&pdu->params[pdu->param_len];
-- 
2.43.0

