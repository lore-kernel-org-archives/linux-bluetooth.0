Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579325;
	b=wzmdPcu+j5yqGS61Qtmd1eHFk6CRtqse7QZ2kMPjYTNamrfA/AYChYlah4zRQGC+aiCv
	 eNOwyxaMbhQBE/u0E3nKxdBiVbrMToMeoW2uLp7spo1iccnQVPOEU/I8GoKJuKktLZrx7
	 tjWreipv5gfOBH9a8FqZe0vQOkuK5bu5h2VKireAjq4XVyaPutlmJH3x0U/OwTvDR+QAZ
	 hXmhX0MddtL+fdLTc6y+xB0AVBzU3lriURoVU5QiKv2eqACdpvMSYqlwcQdhdKrYwZkUS
	 D+vzaapBmlElVzJ4Knx3apevKrPJ1ynuIUbEY5vrWkT/5l/VvK8WedbAVZMdIW+oiXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=z5EDa5toKJI3EDYZLjNqyVlGJqHlTSF0A4NyfCjnofI=;
	b=oLhX6cscGGdo/xGh7A+jPPMNNziH6ci2iLUbACSGVYgh+V8NCIK7P2GSZUMdDQ+mDf45
	 8lS4tlMYQTX2HWea34+xL6YtU/yYHYs7/q6ftpJRzsU69/2q2/VUmXnYwYCsQtb3M7CJe
	 0ecZhZh2WR8t2whf4NKfHvOa+2ZZPjhyMTY5FqUcwN7qi1Fp+vAJuYBvvkQAfYlAnfoF5
	 /0jfWryvyAsDaOut7ip0+JmmyHXCV4+uVt13mj8hJgbk7hyhDZVMN2UyKB8aHWtdCTpbE
	 0xC+mlNhaNZ0P949av5ejoY+Bvfst9QbxABggR9AeSA2ZpploasJbUbMkHje86aGr5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hanafjedle.net;
	spf=pass smtp.mailfrom=hanafjedle.net;
	dkim=pass header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=DeW8IFw0;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 182B8606A682
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 07:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 182B8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=DeW8IFw0
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c56e8381bbso274920e87.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 23:35:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hanafjedle.net; s=google; t=1797579323; x=1798184123; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z5EDa5toKJI3EDYZLjNqyVlGJqHlTSF0A4NyfCjnofI=;
        b=DeW8IFw0LegRiBplejRYHQtOrdQKAMaLWR9CTLd/v9ky0mL5wp7a+/tRv0kP9PcmA6
         /WSZJCctNM0bkQhl3QMvUP787OdxvG9fZROGuToaiqpkMQ9indi2jarvR2ogbieuew2b
         Pjh0uxBhHqstxCmW7KI6PwuBq6QcgPHPL3QGQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797579323; x=1798184123;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z5EDa5toKJI3EDYZLjNqyVlGJqHlTSF0A4NyfCjnofI=;
        b=Mio4FjdAwuB4zBUqpvywLjYMmf/Sxo4arGT0dYMj6ByP/wCUj1taINxSEuA6rqxrl2
         CUoM7gQ4HeE/U0pEz0Li4CEP95y8YCUpjtaslpYLpiyoTyhhRkf116U408EYfVXVAM38
         fkrE9r5MwkVSgetYkBlQO+t60/C/EBas+vNR0OUUsEaWECRtyDMHr3P0pqVKdN9nbNOJ
         n39d53QcZ2V2TffOaWg9clm9Fcu4GqPkAKaF/uSeJOI70tVSGC3OdlmemLc5lTWbCPFQ
         s/xVXRumaQuFQy5cWxq3TmjRy6Zc/w15SJxg0fi+RmK9Q5puaP20z4p1lfET+DHCP76N
         HhqQ==
X-Gm-Message-State: AB4q+uEoUTPWoZO00W5wpdYK9BCyuBay21xF57EaJ0v4iqjT3THZzYHY
	S8EI2p4uZAwA8e5F2Qpo25yJI7Gm66nBxFbjTmTWRajJQiim/h8jHd1gI3RNBV194wz6NC2DQt6
	9OUlelqCmEA==
X-Gm-Gg: AZFdTZeFjloQQEX9+SDOazY3oLGxK5lzUcjdPe2/3bWo5ujBy1TXi2GsvJN2ho3ddny
	dbO+yYSxBVIKlhtcqBf7rGRNQuBOUKfvZ1vVdOsSGX7M6FjwinSPVMfV7dolVFYuJG9kQZC7oz8
	4q4GIC0FUokU3tzMqnqUqPMyZoqVyAiPKc7wmFvKvq5IccQaPJQKAYc4jPQSVs3ocKzGZ7I+c63
	y7BKdhwqfGBB3RxphXTNWOey4GH793YQtc1iYOWnUe0Gfxat+DwGotWaL7ISrPstGiD3leC60D/
	p5StiM4evSlNAqAt1YhS7V25HCha9sVdHpY5yJLLRRLGdzEUftG3cDAy8TaZSiU1xwKatXBlmxy
	MfUQEV68xYIN/WT3d/7ZUGOVlv8O+478cF+Wjx2L59EsaeqQQOKD8uoyXgaJGg3LzZO8+yjrIUO
	h9Rort0vWVMJo4Hf3OsNrc8PRqSYul/AhnRmO++aSo7ATwaYL7eQVTLbpzm8xoJyotJKFa49/HG
	wlCmLELAGTD1QMx53exgzFUu39qS6adH/bl7WQzTYPhja1RwBfSuXFZRDetYoqfCZ8bTlW3NyhD
	DpcrD4KRp1eBeCYLI2DWIkRg045HplCrxeuirq3QTOGydatw2hvavcABOMzZexixnQl9PczH6c8
	A0bGz8oFjknl8gwX/NNar9MnHBJZ2RY+LwwUm37aHbkPKZH3KYl+PeQVT
X-Received: by 2002:a05:6512:2511:b0:5c5:71d3:7b5 with SMTP id 2adb3069b0e04-5c571d30968mr152964e87.44.1797579323052;
        Thu, 17 Dec 2026 23:35:23 -0800 (PST)
Received: from odin (59.92-221-47.customer.lyse.net. [92.221.47.59])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5400dea38sm2294578e87.0.2026.12.17.23.35.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:35:22 -0800 (PST)
From: =?UTF-8?q?Asbj=C3=B8rn=20Enge?= <asbjorn@hanafjedle.net>
To: linux-bluetooth@vger.kernel.org
Cc: =?UTF-8?q?Asbj=C3=B8rn=20Enge?= <asbjornenge@users.noreply.github.com>
Subject: [PATCH BlueZ v2 3/3] avrcp: Answer SetBrowsedPlayer in the target
Date: Fri, 18 Dec 2026 08:35:19 +0100
Message-ID: <20261218073519.2712548-4-asbjorn@hanafjedle.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218073519.2712548-1-asbjorn@hanafjedle.net>
References: <20261218073519.2712548-1-asbjorn@hanafjedle.net>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Asbjørn Enge <asbjornenge@users.noreply.github.com>

The target had no handler for SetBrowsedPlayer and gave a General
Reject (Invalid Command) for it. Its players have no virtual filesystem
to browse (their feature bitmask says so): one of them is answered as
not browsable, another player ID as invalid, as the specification has
it.

Assisted-by: Claude:claude-opus-5-5
---
 profiles/audio/avrcp.c | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/profiles/audio/avrcp.c b/profiles/audio/avrcp.c
index a2554910e..4ccd1f784 100644
--- a/profiles/audio/avrcp.c
+++ b/profiles/audio/avrcp.c
@@ -2149,11 +2149,42 @@ failed:
 	pdu->param_len = cpu_to_be16(1);
 }
 
+static void avrcp_handle_set_browsed_player(struct avrcp *session,
+				struct avrcp_browsing_header *pdu,
+				uint8_t transaction)
+{
+	uint16_t player_id = 0;
+	uint8_t status;
+
+	if (be16_to_cpu(pdu->param_len) != 2) {
+		status = AVRCP_STATUS_INVALID_PARAM;
+		goto done;
+	}
+
+	player_id = bt_get_be16(&pdu->params[0]);
+
+	/* The players here have no virtual filesystem to browse (their
+	 * feature bitmask says so): a player that is one of them is not
+	 * browsable, which a CT handles, where a General Reject left a car
+	 * waiting.
+	 */
+	if (find_tg_player(session, player_id))
+		status = AVRCP_STATUS_PLAYER_NOT_BROWSABLE;
+	else
+		status = AVRCP_STATUS_INVALID_PLAYER_ID;
+
+done:
+	DBG("player 0x%04x: status 0x%02x", player_id, status);
+	pdu->params[0] = status;
+	pdu->param_len = cpu_to_be16(1);
+}
+
 static const struct browsing_pdu_handler {
 	uint8_t pdu_id;
 	void (*func) (struct avrcp *session, struct avrcp_browsing_header *pdu,
 							uint8_t transaction);
 } browsing_handlers[] = {
+		{ AVRCP_SET_BROWSED_PLAYER, avrcp_handle_set_browsed_player },
 		{ AVRCP_GET_FOLDER_ITEMS, avrcp_handle_get_folder_items },
 		{ AVRCP_GET_TOTAL_NUMBER_OF_ITEMS,
 				avrcp_handle_get_total_number_of_items },
-- 
2.53.0

