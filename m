Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624260;
	b=5FNuZ/WZUwIcuoko+fFtj+nxay7EwZa66DoE5xIh+EcXxdeh9z8pfPSa/fyhzWXTJsJ/
	 cIQleSVBCEFqe1P+K+jkK8CchUmgE2A3SGj7WVYpCcwBY1wXA3AbryxHO1BQRAtpUH9sz
	 wYAVMkWkfNyg4zVP5lz4PHK9XPL+E/SHUl/bU6Z1TPObVmoZKJJ95FWVCxNJgbmoyTOQk
	 UlQtmEYF92MYyB7lWCKOYNbSQQqpLDOwQZ3v4I2rwl3x3KpO9ysLJPv1BcJveUV/uTvcl
	 UlUX4G+qm8QG/P4NRpvgCb7HkNk1HJ2b8DdPTB/zYPMp0l4NgqVxz4iQKqmcF3Fd7Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624260;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kBl5FOd9vV5TNLTOptm1AFvhhG4la3UVZ0YhQ3XPFFE=;
	b=kNw0MaB3PCrdSqGojclwdUupe+JoXCbQ1OJwgiQyaHQ/gvjbD9fsqdKzLdb20soYE23n
	 EHv3SMlUCAcapR++nWMB4ambxuvEqk49yAwrMg8WyEUgEzLdLvaVvExmHqoGSBGvSkrz1
	 8i2PtEaPPn5unObzRRxwgamAPecRPGjxvartldRobzn8J+Auir8c+6EKeHvImeGdK24Qu
	 aIbM7St7EaVK1FRszNfhvUPfa8zIx4EdeW2enjMxImizcsYSmmRK4tZmN4wqyUBGlJSW+
	 dLkME0r11IeqHai/h7PHjOr8vThAcbPhG6QVgp9oNb6o2umURQ/QJG+N02jmw9wMLug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=pxxe8b+d;
	arc=none smtp.remote-ip=203.205.221.153
Received: from out203-205-221-153.mail.qq.com (out203-205-221-153.mail.qq.com [203.205.221.153])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF16606A31F
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 09:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEF16606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=pxxe8b+d
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798624251; bh=kBl5FOd9vV5TNLTOptm1AFvhhG4la3UVZ0YhQ3XPFFE=;
	h=From:To:Cc:Subject:Date;
	b=pxxe8b+dUVFEIDVKuX5lZmdzM/5oR97s5Jk+7DS917Zv2LhH7+A3ypgAI6UcCSv+J
	 pSjm5+xZB0P4WmsqlnF5YX0M+8EKwPyaI15CEphKG7+lRDGQpv7xjhiCv3Es7SLiWM
	 sIfkGan+mXoC6DLWd8rVsLFpn30uw2IvLgvDt5cA=
Received: from caitao123456-pc.. ([116.128.244.169])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id CB1110B0; Wed, 30 Dec 2026 17:50:49 +0800
X-QQ-mid: xmsmtpt1798624249tkc3wq7pa
Message-ID: <tencent_5D2AA06BBB75A3A5ED86BA0C9ACF613CF705@qq.com>
X-QQ-XMAILINFO: Nas0IpQ89YT6nnrVaOTzdAvzuiFpZR6A/VLyO+HclQEt63c3/0qqxTaS2Spw/K
	 XvjZnzl8vAiQ1d56nFWgUvWm0j2nttlzKZAmS7ffnlbCLsjOBKvgIEU8g6noKHE3RbDtrpLHfLby
	 7/Ni9fKQJ4H4Kk7jTdacoQsbxiLbskx4+iQc+6L/pkkasROt0S9rA1hTOrFnVzgYcVrWW8S6w5T4
	 IX6HmK4lyamqnnQhh/Yh8ftOz90st9BiDBmUCN1iIbtF87tZkAGBLAy2GFRYb7L6SAc2I+EiYs2C
	 +6h24B3lPalXr+b1gikUGSMOKCDvSHooorXDpe+uIHxemcqJc/ODrzkZDQKT0dP8ImznDA5FlDDC
	 7BfZA6nD66DfOKHhyG0vcoXsSnNQ8SkPgW6Pfyz7EVrDoWydo9Ajc2K3/eUVHoG2V31txR70zQH3
	 jvQH92oFt8c9twRwyMsBssK46g9WyvkUmXyJr+aSoVMgF4hmWA7SVySbYM0S2TRpbgiWSZ4joX6D
	 y/v46Kb2o4r2GAJc4++ywCMbcydliJlNxN4yimUl6K2A20sj8iD4blgWB3ENd8BbPnhaWW4aYCUU
	 +FT+P8aVb5f/tvyj2+OOe3NPisaeM/q07iRUx1pU3i/ZYZFDDlSgpw6q7of4Em0v6YG6KhL+FuJZ
	 oFtisftqN5ntrMbDwoGDhY3XT9H3nsju6G36AzOoI/off5IqjbAcVOS35kbMfHaZGW0cCKZjBtzS
	 I2YFdPNfo9YMABwAooZoSS7W+UDK0t0+36ufBnk4RMsUdshUB+D1jPPTeswQQnQWsFlaOaB6qT21
	 3x8vobXk7uBmWvmUo3qw3HiXeiu/BF/Q8trmNc0nJ+VOAt6z09tJBktaYq/V5GwqHy0wf+cikcaz
	 KzENREhKs0UMFLAbeH0nNDvaePUuSpBaW7wQldMfDR/sKY6axrW+ElgGeYwAO0M8xF4YNDGjhjNr
	 5wVZ5LtKJY40wBfBka53ipRhFXN94bTlyYdJ590fY6nv9ClQjq76VlFEWd0b/e+5UpAAZzu1y3cH
	 N564q8HVY4oSIHQ8+7048SYpoOZW4WYm1k7kp9SA==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Tao Cai <294305068@qq.com>
To: linux-bluetooth@vger.kernel.org
Cc: marcel@holtmann.org,
	luiz.dentz@gmail.com,
	Tao Cai <294305068@qq.com>
Subject: [PATCH BlueZ] shared/att: Fix bt_att_set_security return value type
Date: Wed, 30 Dec 2026 17:50:37 +0800
X-OQ-MSGID: <20261230095046.495391-1-294305068@qq.com>
X-Mailer: git-send-email 2.43.0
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

bt_att_set_security() returns bool, but on the no-channel path it
returned -ENOTCONN. Since bool conversion treats any non-zero value as
true, callers would believe the security level was set successfully
even though no channel existed.

Return false instead, matching the other error paths in the function.
---
 src/shared/att.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/src/shared/att.c b/src/shared/att.c
index 0dad42cac..faa71d1c4 100644
--- a/src/shared/att.c
+++ b/src/shared/att.c
@@ -2155,7 +2155,7 @@ bool bt_att_set_security(struct bt_att *att, int level)
 
 	chan = queue_peek_tail(att->chans);
 	if (!chan)
-		return -ENOTCONN;
+		return false;
 
 	return bt_att_chan_set_security(chan, level);
 }
-- 
2.43.0

