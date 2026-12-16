Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428309;
	b=LMTCp6W5+HhVkjrvvDMsiHLE94qjdYKy439dnO+8p4X/RwqBC1ekJ1HjzBwbxccTajD3
	 NAMd8m6v8v0UzAEM/6q4EDREF4b3ADuybVWvh643YGJpXMokopbyS7TE1YesM29J6AWOi
	 DJvSS+RHJWkGXsnljJhPQbBd4L2s3ImkDAjFbyIvLpU+OUptUL+hQipY0+OLO69m1kXK7
	 5bwmXk1Z3XnGnd5GTjSbwm3EhKnCDbViD9iPvlP232L+RiSou3jWXQZWVCaUTzvbZhkC6
	 sr5Ijcts5nhu4Q8j/FYSNuhFxT1PewqfMZy+vJiBtZpLifII8MyEArzDnkUHuCOKbSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=SYTNSm/h+PaPcK2K0CksS+jlxqcwY5r4jTu6Ay+mM04=;
	b=0f8jQC087RcvJKuch5QZkKo3F8ejknT/AtT2ceOZ+tlRTVg7bKlbAsVQIO+VM+BtSwfr
	 f7e+jYdGc1JOapNFJwlk3wOtptBosWsS9ICLeQCAl0QzhqycQ41NrO8P2F820QGs3d92W
	 YRMukiMC/MI5uZ3DX0CCnHKKeBl6MSV8n50KnBFRKt3D2DiHeFwgGhNQq3xw4dNmCQjgy
	 2A/UNzEfliPXe6guX5KLrBUL0j6AdJbG8Az4ZslBQYOzyWp+Bk9ugCK+/fYAR0XHWDP3l
	 CkZzjR8oWshb75Vg96UDggL0Op2at7romgb6uuLtPAY5Gtqik6AWA+WQk0bQlZ7t/SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hanafjedle.net;
	spf=pass smtp.mailfrom=hanafjedle.net;
	dkim=pass header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=g5wvrrYG;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FD31606A33A
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 13:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FD31606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=g5wvrrYG
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c3b24a1eafso1350272e87.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 05:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hanafjedle.net; s=google; t=1797428306; x=1798033106; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SYTNSm/h+PaPcK2K0CksS+jlxqcwY5r4jTu6Ay+mM04=;
        b=g5wvrrYGkVqgIbT/QTUBeXVAkr7HIOF58eBbUtKDtjy9YEwJr5SZiBGdPM5PNNfRRA
         QPK7tEDTftCfe7tddiKN5CKwpVOkYpWwT8I8YNKfclw58jHuAn0wS+GbAODUmz28iNzs
         nUKWKR02GQaZht3LbxW0wfRkWjBdKSW3KziqI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428306; x=1798033106;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SYTNSm/h+PaPcK2K0CksS+jlxqcwY5r4jTu6Ay+mM04=;
        b=T6bPQrEki4ZJ5hacVbE6fRqLQtoEGL+ddNlLvLnT+KZgIZ/dgCpksUJCYUXtTRuuZp
         Nw7WukJzKT6NLoKSNO9S1UY3YhHHVhyvU+ShtUoUwJzbYMLnjO2gFk2yZTUSAec+1wFY
         SnAzNtb/MPf7sgJAJ7dSZNV7fz/4d+CXE4TBfeiQzVJvB16HTlHK4cwVXaOo2+NWonSX
         G0tpL0s1p6BgQF/qfo24bNl+4M85rD8Odt1bDMolJZebqQXsENl6dPFzM/6UuB2YA/0s
         VTQvrMVC9XRQQ/nBBLP0BZCmSv0eW0hLkCmWMm77oamNMpUBW1e6CDaSRFGF/GK3TkfS
         E0iA==
X-Gm-Message-State: AB4q+uGhncvuXNeTnUCKaBT5SFxq+1AipgWQ1+cYaYa9sPXl3o85PZHV
	fI0cgSELfHOjD1axodGoYXj5Oom+FGwk0Xf12pFnynk0ruvFVEyz6QQLaYZNmgqqOM7NtSpo2mg
	gRUoxizTIkw==
X-Gm-Gg: AZFdTZdkZP0axY6+EmQKQyDxZjo27ilNurjdT8CHAMQBzcPiiPTv61pOpTLewKr3lrO
	UmCooaujEU9JGAjo6o3eG0fPtzqCKjJCCxl2iYD15a0zbsNyTsAY5TW2x6nU2JOhR7rKBaKa8lD
	+xSI+w14n/TTy2cWyOeAO8n2fbnMN+vU0H6KqV5wu9FSYGZdTioAwd6qDmuU7ySeEIpxfNAiMsY
	5cZ6qHiBtzxwpw5P/e+Lk5bbd4YDnUJKcZ4BzOofgTcbeHTCLFESp9DdE63l6zWWnLnA6Jsl9Jn
	nEqeOA2DIe7iDup5HUYIj4ihBt2vmNLr2fJt2KrHbmp/mOnCDoFxQl4tLnBNF0W8k+EG9UfR9vz
	bs4RuYONt+Q0uPu6LYbWB3UU13iO9zzRzY74pEqm5YU4mw3hPAIlGNNgxFYy2cb31qveB8QdvFq
	ycNyYJnOduixkz+xxGYrZlbjl0Wm8KwKCoTrJOkUiVqwdbxkcseqGA3T3b6ux+OGSPpEAWPLvlE
	L2xPmzBbpI0Qp0/pxYyWXjEQNqZf6hPQPmd3BWRcrOr6upZmXIgdDDDhfoXEUcTLAROP2n3GlFP
	1j9RC+mEbt28lMqARV1YcSiZFAkLgY/wBFX1OI5C6quQ1w9Tw3I80ZRhCUV0yrZMreOV5YXgk+U
	hO95BGUuCuJD7UF+5TwH0kKTATCpWmJKeYiABEp6r5F04G+0ybl1pn60=
X-Received: by 2002:a05:6512:1185:b0:5c3:97ea:4dc9 with SMTP id 2adb3069b0e04-5c54dbc58ccmr492699e87.2.1797428306417;
        Wed, 16 Dec 2026 05:38:26 -0800 (PST)
Received: from odin (59.92-221-47.customer.lyse.net. [92.221.47.59])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9def7e34csm6446171fa.33.2026.12.16.05.38.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:38:26 -0800 (PST)
From: =?UTF-8?q?Asbj=C3=B8rn=20Enge?= <asbjorn@hanafjedle.net>
To: linux-bluetooth@vger.kernel.org
Cc: =?UTF-8?q?Asbj=C3=B8rn=20Enge?= <asbjornenge@users.noreply.github.com>
Subject: [PATCH BlueZ 2/2] avrcp: Answer SetBrowsedPlayer in the target
Date: Wed, 16 Dec 2026 14:38:24 +0100
Message-ID: <20261216133824.4013567-3-asbjorn@hanafjedle.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216133824.4013567-1-asbjorn@hanafjedle.net>
References: <20261216133824.4013567-1-asbjorn@hanafjedle.net>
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
index 17f553c1a..472cfd564 100644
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

