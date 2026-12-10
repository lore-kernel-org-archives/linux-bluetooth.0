Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898760;
	b=rRSekYfVpFtWcJoBV4wGtLYqlLYXzyePxos2j4lXXFpHcJpdxGqlEQAR32lHl+zk9h75
	 ATixwubWCinrHZBrH5q+dtY0NNyQSn1MV53ZTnlsiGLO10WLwFdAedz0qqz23SU8GmWPR
	 poR5XgESg5d/inmEAepE9FqonIQVNZhKIpx0pEW1lYgig87wkQaSReOEAQ5i4ZKX8y48L
	 B6HZaZeLO0l5lgi5LoUWLrcUK/px5ZsYgoY59l1rdknONnGCShp12o5mQVrx9CZLrsdqR
	 biIpkoNyoQN7LFbvrG49xuiTMEeOM9S5pauSNla56+6uZyKQ4QsNnlYNRjUJHelkcfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3BDS1UrwPf3P+i7a+X5Yrvl64vk9DSkAutA/WDEu8Jk=;
	b=iyJAc+wP7CvKvGXI27vFtLYx3R7+e7LqlXVTZsEfUBskuz+KXP0bKKohSJkzG+1U+YNP
	 od3PnZgjruh1HvboDBB483h1eYhydNf/w57NGbSq8H3gBGdpaHkBE2z5E52YWzvzpY2xL
	 9lsOzEG1LCPW3/VPAYE1UY9S1/GzwvMwm3yEl+3Nto4Gn3ZtGiDcmgkLT3mSrEc8wok5m
	 q70uixKum7fYZ91gqIysrlw0Ovw9IZoWeIs18vOZFSGvt6uzoOcC+ytG3gKeINSZBtJUn
	 wp+f3i0D/Ked2hTsLz3yGyTgjOKqgnX0M4eZncF+QyIn5GHDR1EW1Xd5Yz6HMGUfapg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=0DzRKRD+;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 116C9606A323
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 10:32:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 116C9606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=0DzRKRD+
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48dee593f18so368107f8f.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 02:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796898758; x=1797503558; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3BDS1UrwPf3P+i7a+X5Yrvl64vk9DSkAutA/WDEu8Jk=;
        b=0DzRKRD+EXlTDNHKZMV7ydCyg1QFBv+vSzfuwQ13ZjyBNqY2voLbYchypLHCJQUztP
         Ck3bYIWGMo1QJZ/WlhLkQUR8oLqEowe8ubXhTwGcBvcq7TLAzbetBvUvnvCzwOn2ncPo
         i7i6jjfxLYgCM5OMP1LiZIVcKzf2fbnFkS6bU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898758; x=1797503558;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3BDS1UrwPf3P+i7a+X5Yrvl64vk9DSkAutA/WDEu8Jk=;
        b=oOel6GEoi923p8y+vIggCqyvqdAHWrw5s5lwEkSKbOu0g9zO6JuBXSfX2WrIu00YfM
         gjsvtWkB6TEt6kGlczDFPztklcdoyzBVNaoLS9Fb+BM0nhHTA43Qm67Va93W70M0OPw0
         LbluA0F/eIU64BvXfb9zAn5rLva2+8xp8t26cLaQ48gNRtQOn3Xoryq5mK3P0aujppK7
         TBFmVhjnOCxGuBTpgj5ZyV9GLeLi2b540O3af7wf9/3/zZDy7d2y1PrjTR4qOiqMayG4
         iOnKRlvoGY7HDPC741JdB1kF4zJzCoGj6TZDgvNqiEIpnlwypZk6VfeGpTgBGtmAMbsb
         ujZA==
X-Gm-Message-State: APuU4Z9EIQkL0gKejyJL1IqdVJ42B5EuMN68okbmKxk9IxKTsUfAlvT7
	MwbaT+0pPdBzKPAy3a8mvr7eJQ6Y4lGTm7ALuwjdlqs2P0xRKKhiiw+uoFRoo6L+T6bImhdPOAP
	7T5wqDqA=
X-Gm-Gg: AZFdTZc6MCWK9gsjRNvFwvcEFLW8ZzWR51JwMRhyhdilVX8l6BqQzXMXbxjDK34O7QU
	rsMQ3RotPESFqIounRD+lDl/ONX+5oOy/FkI5oWf8TBhvFrM7y1bqF1TdFKopkqMeTr9sUkxVup
	DzjXeSK4p0RKMYZ3Vea4pzK8pckFlUw6yWme0TuZozql5P/Mcof6KcUFyb0K89l1gLy5LjbhkJ3
	bWzjSqSK/g/yFOp28rEi8Y48o7yGajAOfEnI3IVeSdQEzsfdzQLdnUihXLye87GaEZALFMZg4Se
	Bh+U+iw0+aPNo04P2V7BbQPNdP7D/DECJqEtztIrNLWG79kuH0kyVJ0o1KJQO9ECMcSHGWYmwNX
	5jxSGwaptiP6+KjYnmN2sYeimsHQtxTT00P83X+w6gUteLAiex3Bu7jaddTlNCJl90r7OcirtHy
	FP8STX0EkWL/N963rCDoyDTwVIXTHWLLhIw04IrV0jbLb/VD3A8e27SkBdbhMYW1xcE0QJrGsZc
	ysVC0txPFVbZoC4ViaD1Oevk/Wpb0ARCgNxxp2pni4Km6FgpvuTdwYiIoWo8zf3NFfxeqsZR6bc
	VDgkT9QmZub560MbH4pUly2XhxpOsdyfCJT74hTzdIAaXA55QQ==
X-Received: by 2002:a05:600c:64c6:b0:4bb:9a6c:8712 with SMTP id 5b1f17b1804b1-4bc0ed3325emr105114965e9.12.1796898758388;
        Thu, 10 Dec 2026 02:32:38 -0800 (PST)
Received: from SMI-ubuntu.sueba ([2a01:390:0:101:8996:de84:bbe9:eb7f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6c2bsm12773723f8f.5.2026.12.10.02.32.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:32:37 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v5 09/10] unit/test-media-player: Add test for stale NumberOfItems reply
Date: Thu, 10 Dec 2026 11:32:23 +0100
Message-ID: <20261210103224.491173-10-simon.mikuda@streamunlimited.com>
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

The number of items of a folder may be reported after the client has
moved to another folder. Check that it does not replace the number of
items of the current folder, while the current folder's own is still
taken.

Assisted-by: Claude:claude-opus-5-5
---
 unit/test-media-player.c | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/unit/test-media-player.c b/unit/test-media-player.c
index ba10e5175..53dc6f69b 100644
--- a/unit/test-media-player.c
+++ b/unit/test-media-player.c
@@ -770,6 +770,33 @@ static void test_total_items_scope_change(const void *data)
 	g_assert(context->total_items_calls == 1);
 }
 
+/*
+ * The count of a folder that is no longer the scope must not replace the
+ * count of the current one.
+ */
+static void test_total_items_stale(const void *data)
+{
+	context = create_context();
+	if (context == NULL)
+		return;
+
+	g_assert(media_player_create_folder(context->mp, "/Filesystem",
+					PLAYER_FOLDER_TYPE_MIXED, 0) != NULL);
+	g_assert(media_player_create_folder(context->mp, "/Other",
+					PLAYER_FOLDER_TYPE_MIXED, 0) != NULL);
+
+	media_player_set_folder(context->mp, "/Filesystem", 0);
+	media_player_set_folder(context->mp, "/Other", 0);
+	media_player_set_folder(context->mp, "/Filesystem", 0);
+
+	media_player_total_items_complete(context->mp, "/Filesystem",
+								TOTAL_ITEMS);
+	media_player_total_items_complete(context->mp, "/Other",
+							TOTAL_ITEMS + 1);
+
+	call_get_number_of_items(&context->pending, number_of_items_reply);
+}
+
 /*
  * Search() shares the pending request slot with the other browsing
  * requests, so a busy Search() must report EBUSY like they do.
@@ -834,6 +861,10 @@ int main(int argc, char *argv[])
 					test_total_items_scope_change,
 					test_teardown);
 
+	tester_add("/media_player/total_items_stale", NULL, NULL,
+					test_total_items_stale,
+					test_teardown);
+
 	tester_add("/media_player/search_busy", NULL, NULL,
 					test_search_busy, test_teardown);
 
-- 
2.43.0

